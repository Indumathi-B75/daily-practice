-- DAY 13: Data Cleaning
-- Convert raw TEXT columns into appropriate data types.
-- Preserve the original raw table.

-- Rebuild the cleaned analytical table when rerunning this script.
DROP TABLE IF EXISTS day13_online_retail_cleaned;

CREATE TABLE day13_online_retail_cleaned AS
SELECT
    invoice_no,
    stock_code,
    NULLIF(BTRIM(description), '') AS description,
    quantity::INTEGER AS quantity,
    invoice_date::TIMESTAMP AS invoice_date,
    unit_price::NUMERIC(12,2) AS unit_price,
    NULLIF(BTRIM(customer_id), '')::NUMERIC::BIGINT AS customer_id,
    country,

    -- Data quality flags
    invoice_no LIKE 'C%' AS is_cancellation,
    quantity::INTEGER < 0 AS is_negative_quantity,
    unit_price::NUMERIC < 0 AS is_negative_price,
    unit_price::NUMERIC = 0 AS is_zero_price,

    -- Standard sale definition
    (
        invoice_no NOT LIKE 'C%'
        AND quantity::INTEGER > 0
        AND unit_price::NUMERIC > 0
    ) AS is_standard_sale,

    -- Revenue for each invoice line
    quantity::INTEGER * unit_price::NUMERIC(12,2) AS line_amount

FROM day13_online_retail_raw;

-- Verify cleaned table row count
SELECT COUNT(*) AS cleaned_records
FROM day13_online_retail_cleaned;

-- Verify record classifications
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE is_standard_sale
    ) AS standard_sales,
    COUNT(*) FILTER (
        WHERE is_cancellation
    ) AS cancellations,
    COUNT(*) FILTER (
        WHERE is_negative_quantity
          AND NOT is_cancellation
    ) AS other_negative_quantity,
    COUNT(*) FILTER (
        WHERE is_zero_price
    ) AS zero_price_records,
    COUNT(*) FILTER (
        WHERE is_negative_price
    ) AS negative_price_records
FROM day13_online_retail_cleaned;
