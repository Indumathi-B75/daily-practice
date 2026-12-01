# Day 13 — PostgreSQL Transactions and Online Retail Analysis

## Project Overview

This project demonstrates PostgreSQL transaction management, ACID properties, transaction isolation levels, data cleaning, analytical SQL, and query optimization using the UCI Online Retail dataset.

## Technologies Used

- PostgreSQL 16
- Python
- Pandas
- Docker and Docker Compose
- Ubuntu on WSL

## Project Structure

```text
day13/
├── 01_setup.sql
├── 02_data_profiling.sql
├── 03_data_cleaning.sql
├── 04_customer_spending.sql
├── 05_customer_ranking.sql
├── 06_monthly_revenue.sql
├── 07_average_order_value.sql
├── 08_purchase_frequency.sql
├── convert_dataset.py
├── DAY13_NOTES.md
├── README.md
├── query_plans/
│   └── optimization_results.md
└── data/
    ├── raw/
    └── processed/
```

## Topics Covered

### 1. Transactions

- ACID properties
- COMMIT and ROLLBACK
- READ COMMITTED
- REPEATABLE READ
- SERIALIZABLE
- Serialization failures and transaction retries

### 2. Dataset Processing

- Excel-to-CSV conversion using Pandas
- Raw data staging
- Data profiling
- Missing-value analysis
- Cancellation and negative-value detection
- Data type conversion
- Creation of a cleaned analytical table

### 3. Advanced SQL Analysis

- Common Table Expressions (CTEs)
- SUM() and AVG() window functions
- LAG()
- DENSE_RANK()
- PARTITION BY
- ORDER BY
- Customer spending analysis
- Monthly revenue analysis
- Average order value
- Purchase frequency

### 4. Query Optimization

- EXPLAIN ANALYZE
- Sequential Scan
- Bitmap Index Scan
- B-tree indexes
- VACUUM ANALYZE
- Buffer and execution-time comparison

## Dataset

Dataset: UCI Online Retail

Original records: 541,909

Columns:
- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

The raw dataset is kept locally and is not included in Git.

## Database

Database: `day11_db`

PostgreSQL user: `day11_user`

Raw table: `day13_online_retail_raw`

Cleaned table: `day13_online_retail_cleaned`

## Execution Order

Run the SQL scripts in this order:

1. `01_setup.sql` — Create the raw staging table.
2. Import the CSV dataset into the raw table.
3. `02_data_profiling.sql` — Inspect data quality.
4. `03_data_cleaning.sql` — Create the cleaned table.
5. `04_customer_spending.sql` — Analyze cumulative customer spending.
6. `05_customer_ranking.sql` — Rank customers by lifetime spending.
7. `06_monthly_revenue.sql` — Analyze monthly revenue.
8. `07_average_order_value.sql` — Calculate average order value.
9. `08_purchase_frequency.sql` — Calculate intervals between purchases.

## Important Dataset Limitation

The dataset covers 1 December 2010 to 9 December 2011.

December 2011 is incomplete. Its revenue must not be compared directly with a complete month to claim a genuine monthly decline.

## Query Optimization Result

For the tested customer/date query:

- Before index: 55.271 ms
- After index: 2.564 ms
- Observed execution-time reduction: approximately 95.36%
- Index: `idx_retail_customer_date`

These timings represent the recorded test, not a guarantee for every query or environment. See `query_plans/optimization_results.md`.

## Learning Outcome

This project provides practical experience with PostgreSQL transactions, isolation behavior, data preparation, analytical SQL, and query performance evaluation.
