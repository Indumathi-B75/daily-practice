-- DAY 13: Data Profiling
-- Inspect missing values and unusual records.

-- 1. Total number of records
SELECT COUNT(*) AS total_records
FROM day13_online_retail_raw;

-- 2. Missing values in each column
SELECT
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(invoice_no), '') IS NULL
    ) AS missing_invoice,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(stock_code), '') IS NULL
    ) AS missing_stock_code,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(description), '') IS NULL
    ) AS missing_description,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(quantity), '') IS NULL
    ) AS missing_quantity,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(invoice_date), '') IS NULL
    ) AS missing_invoice_date,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(unit_price), '') IS NULL
    ) AS missing_unit_price,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(customer_id), '') IS NULL
    ) AS missing_customer_id,

    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(country), '') IS NULL
    ) AS missing_country
FROM day13_online_retail_raw;

-- 3. Identify cancellations and negative quantities
SELECT
    COUNT(*) FILTER (
        WHERE invoice_no LIKE 'C%'
    ) AS cancellation_records,

    COUNT(*) FILTER (
        WHERE quantity::INTEGER < 0
    ) AS negative_quantity_records,

    COUNT(*) FILTER (
        WHERE invoice_no LIKE 'C%'
          AND quantity::INTEGER < 0
    ) AS cancellation_and_negative_quantity,

    COUNT(*) FILTER (
        WHERE invoice_no NOT LIKE 'C%'
          AND quantity::INTEGER < 0
    ) AS negative_quantity_without_cancellation
FROM day13_online_retail_raw
WHERE NULLIF(BTRIM(quantity), '') IS NOT NULL;

-- 4. Identify unusual prices
SELECT
    COUNT(*) FILTER (
        WHERE unit_price::NUMERIC = 0
    ) AS zero_price_records,

    COUNT(*) FILTER (
        WHERE unit_price::NUMERIC < 0
    ) AS negative_price_records
FROM day13_online_retail_raw
WHERE NULLIF(BTRIM(unit_price), '') IS NOT NULL;

-- 5. Inspect negative-price records
SELECT *
FROM day13_online_retail_raw
WHERE unit_price::NUMERIC < 0;
