-- DAY 13: Online Retail Dataset
-- Step 1: Create the raw staging table

CREATE TABLE IF NOT EXISTS day13_online_retail_raw (
    invoice_no TEXT,
    stock_code TEXT,
    description TEXT,
    quantity TEXT,
    invoice_date TEXT,
    unit_price TEXT,
    customer_id TEXT,
    country TEXT
);

-- Verify table structure
\d day13_online_retail_raw
