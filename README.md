# sales-data-analysis-sql-python# Sales Data Analysis 2023 (SQL + Python EDA)

An end-to-end analysis of a 1,000-row sales dataset. The project uses **PostgreSQL** to answer 20 practice business questions and **Python (Pandas, Matplotlib, Seaborn)** for exploratory data analysis (EDA). Findings are summarised in a PowerPoint deck.

## Project Files

| File | Description |
|---|---|
| `sales_data.csv` | Dataset (1,000 rows, 16 columns) |
| `sales_dataset.ipynb` | Python EDA notebook (Google Colab) |
| `sales_data_ques_ans.sql` | 20 PostgreSQL questions with answers |
| `Sales_Analysis_Project.pptx` | Presentation of key insights |

## Dataset

Sales records from **1 Jan 2023 to 1 Jan 2024**.

| Column | Description |
|---|---|
| `Product_ID` | Product identifier |
| `Sale_Date` | Date of sale |
| `Sales_Rep` | Salesperson (Alice, Bob, Charlie, David, Eve) |
| `Region` | East, North, South, West |
| `Sales_Amount` | Sale value |
| `Quantity_Sold` | Items sold |
| `Product_Category` | Clothing, Electronics, Food, Furniture |
| `Unit_Cost`, `Unit_Price` | Cost and selling price per unit |
| `Customer_Type` | New or Returning |
| `Discount` | Discount given (0 to 0.30) |
| `Payment_Method` | Credit Card, Bank Transfer, Cash |
| `Sales_Channel` | Online or Retail |
| `Region_and_Sales_Rep` | Region and rep combined |
| `order_year`, `order_month` | Year and month taken from `Sale_Date` |

## Tools Used

- **PostgreSQL** (pgAdmin / psql)
- **Python**: Pandas, NumPy, Matplotlib, Seaborn
- **Google Colab**
- **PowerPoint**

## Part 1: SQL Analysis

20 questions covering core SQL concepts:

| Concept | Topics |
|---|---|
| Filtering | `WHERE`, `AND`, `BETWEEN`, `DISTINCT`, `ORDER BY`, `LIMIT` |
| Aggregation | `SUM`, `AVG`, `COUNT` |
| Grouping | `GROUP BY`, `HAVING` |
| Conditions | `CASE`, conditional aggregation |
| Dates | `TO_CHAR`, `EXTRACT` |
| Subqueries | Subquery, CTE (`WITH`) |
| Joins | Sales vs a `targets` table |
| Window functions | `RANK`, `SUM() OVER`, `LAG` |

### Run the SQL

1. Create the `sales` table and `targets` table using the first part of `sales_data_ques_ans.sql`.
2. Import `sales_data.csv` into `sales`.
3. Run the queries one by one.

## Part 2: Python EDA

The notebook follows this workflow:

1. Load and understand the data
2. Data quality checks (missing values, duplicates)
3. Univariate analysis (10 questions)
4. Bivariate analysis (10 questions)
5. Multivariate analysis (10 questions)
6. Outlier and missing value analysis (IQR method)
7. Feature relationships and pattern discovery
8. Business insights and conclusions

### Run the notebook

1. Open `sales_dataset.ipynb` in Google Colab.
2. Upload `sales_data.csv` to the Colab files panel.
3. Run all cells.

## Key Findings

- **Total sales:** about 50.2 lakh from 1,000 orders (average order about 5,019).
- **Data quality:** 0 missing values, 0 duplicate rows and 0 outliers found with the IQR method.
- **Regions:** North leads with 13.70 lakh (27.3%). South is lowest with 11.54 lakh (23.0%).
- **Sales reps:** only David (11.42 lakh) and Bob (10.81 lakh) beat the 10 lakh target. Charlie is lowest at 8.61 lakh.
- **Categories:** Clothing earns the most (13.13 lakh). Food has the highest average sale (5,318) but the fewest orders.
- **Trend (2023):** sales peak in January (4.76 lakh) and dip in September (3.68 lakh). October has the biggest monthly jump (+25.2%).
- **Channels and customers:** Retail (51.0%) and Online (49.0%) are close. New and Returning customers bring almost equal sales.
- **Discounts:** the average discount is 15.2%, and discount has almost no correlation with quantity sold (-0.01).

## Data Notes

- `Sales_Amount` does not equal `Quantity_Sold x Unit_Price`, so any profit figure calculated from price and cost is only an estimate.
- Three sales are dated 1 Jan 2024. Month-wise 2023 results filter on `order_year = 2023`.

## Author

**Kunal Arya**
