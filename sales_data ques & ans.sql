DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    product_id INT,
    sale_date DATE,
    sales_rep VARCHAR(20),
    region VARCHAR(10),
    sales_amount NUMERIC(10,2),
    quantity_sold INT,
    product_category VARCHAR(50),
    unit_cost NUMERIC(10,2),
    unit_price NUMERIC(10,2),
    customer_type VARCHAR(20),
    discount NUMERIC(4,2),
    payment_method VARCHAR(30),
    sales_channel VARCHAR(10),
    region_and_sales_rep VARCHAR(20),
    order_year INT,
    order_month INT
);

CREATE TABLE targets (
    sales_rep VARCHAR(20),
    target NUMERIC(12,2)
);

INSERT INTO targets VALUES
('Alice', 1000000),
('Bob', 1000000),
('Charlie', 1000000),
('David', 1000000),
('Eve', 1000000);

select * from targets;

-- Q1. Show all sales from the North region. (WHERE)
select 
region,
round(sum(sales_amount)::numeric,2) as total_sales
from sales
where region ='North'
group by region;


-- Q2. Find the top 10 sales by sales_amount. (ORDER BY, LIMIT)


select 
product_category,
round(sum(sales_amount)::numeric,2) as total_sales
from sales
group by product_category
order by total_sales desc
limit 10;
-- Q3. List Electronics sales with a discount above 0.20. (AND)
select * from sales;

select * 
from sales
where product_category='Electronics'
and discount >0.20;
-- Q4. Show sales made between 1 April and 30 June 2023. (BETWEEN)
select * 
from sales
where sale_date between '2023-04-01' and '2023-06-30'
order by sale_date;
-- Q5. List the different payment methods. (DISTINCT)
select
payment_method
from sales
group by payment_method;

-- Q6. Find the total sales, average sale and number of orders. (SUM, AVG, COUNT)


select
count(*) as total_orders,
round(sum(sales_amount)::numeric,2) as total_sales,
round(avg(sales_amount)::numeric,2) as avg_sales
from sales;


-- Q7. Calculate total sales for each region. (GROUP BY)
select 
region,
round(sum(sales_amount)::numeric,2) as total_sales
from sales
group by region
order by total_sales desc;
-- Q8. Find total quantity sold by category and sales channel. (Multiple columns)


select
product_category,
sum(quantity_sold) as total_quantity_sold,
sales_channel
from sales
group by sales_channel,product_category;

-- Q9. Show sales reps whose total sales exceed 10 lakh. (HAVING)
select 
sales_rep,
round(sum(sales_amount)::numeric,2) as total_sales
from sales
group by sales_rep
having sum(sales_amount)>1000000;


--Q10. Find the month-wise sales for 2023. (Date grouping)


select
order_month,
round(sum(sales_amount)::numeric,2) as month_wise_sales
from sales
group by order_month
order by order_month ;


--Q11. Label each sale High (above 7,000), Medium (3,000 to 7,000) or Low (below 3,000). (CASE)
select
case
when  sales_amount >7000 then 'high'
when sales_amount Between 3000 and 7000 then 'medium'
else 'low' 
end sales_stage,
count(*) as total_item
from sales
group by 1;

--Q12. Compare New and Returning customer sales for each region in separate columns. (Conditional aggregation)
select * from sales;
select
region,
round(sum(case when customer_type ='New' then  sales_amount else 0 end)::numeric ,2) as new_sales,
round(sum(case when customer_type ='Returing' then sales_amount else 0 end)::numeric,2) as returing_sales
from sales
group by region;



--Q13. Show total sales for each weekday. (TO_CHAR)
SELECT
    TO_CHAR(sale_date, 'FMDay') AS weekday,
    ROUND(SUM(sales_amount)::numeric, 2) AS total_sales
FROM sales
GROUP BY TO_CHAR(sale_date, 'FMDay'), EXTRACT(ISODOW FROM sale_date)
ORDER BY EXTRACT(ISODOW FROM sale_date);

--Q14. Find sales that are above the average sales amount. (Subquery)
select * 
from sales
where sales_amount >(select avg(sales_amount) from sales);

--Q15. Find the second-highest sales amount. (Subquery)
select max(sales_amount) as second_highest
from sales
where sales_amount <(select max(sales_amount) from sales);
--Q16. Using a CTE, show regions whose sales are above the average regional total. (WITH)
with region_total  as(
select region, sum(sales_amount)as total
from sales
group by region
)
select region, round(total:: numeric ,2) as total
from region_total
where total>(select avg(total) from region_total);
--Q17. Create a targets table with a target for each sales rep, then compare actual sales with it. (JOIN)
select * from sales;
select
s.sales_rep,
t.target,
round(sum(s.sales_amount)::numeric ,2)as actucal,
round(sum(s.sales_amount)::numeric -t.target,2) as difference 
from sales s
join targets t on s.sales_rep = t.sales_rep
group by s.sales_rep, t.target
order by difference desc;

--Q18. Rank sales reps by total sales within each region. (RANK, PARTITION BY)
select 
region,
sales_rep,
round (sum(sales_amount)::numeric,2)as total_amount,
rank() over(
partition by region
order by sum(sales_amount) desc
) as rnk
from sales
group by region,sales_rep
order by region,rnk;

--Q19. Calculate the running total of sales by date. (SUM OVER)
select
sale_date,
round(sum(sales_amount)::numeric,2) as daily_sales,
round(sum(sum(sales_amount)) over (order by sale_date)::numeric,2) as running_total
from sales
group by sale_date
order by sale_date;

--Q19. Find the month-on-month sales change for 2023. (LAG)
with monthly as (
select order_month,sum(sales_amount)as total
from sales
where order_year=2023
group by order_month
)

select
order_month,
round(total::numeric,2) as total_sales,
round(((total- lag(total) over(order by order_month))/lag (total)over(order by order_month)*100)::numeric,2) as mom_pct
from monthly
order by order_month;