WITH customer_purchases AS (
    SELECT
        customer_id,
        invoice_no,
        MIN(invoice_date)::DATE AS purchase_date,
        SUM(line_amount) AS invoice_value
    FROM day13_online_retail_cleaned
    WHERE is_standard_sale = TRUE
      AND customer_id IS NOT NULL
    GROUP BY customer_id, invoice_no
),
purchase_intervals AS (
    SELECT
        customer_id,
        invoice_no,
        purchase_date,
        invoice_value,

        LAG(purchase_date) OVER (
            PARTITION BY customer_id
            ORDER BY purchase_date, invoice_no
        ) AS previous_purchase_date

    FROM customer_purchases
)
SELECT
    customer_id,
    invoice_no,
    purchase_date,
    previous_purchase_date,

    purchase_date - previous_purchase_date
        AS days_between_purchases,

    ROUND(invoice_value, 2) AS invoice_value

FROM purchase_intervals
WHERE customer_id = 17850
ORDER BY purchase_date, invoice_no;
