WITH invoice_totals AS (
    SELECT
        customer_id,
        invoice_no,
        MIN(invoice_date)::DATE AS invoice_date,
        SUM(line_amount) AS invoice_value
    FROM day13_online_retail_cleaned
    WHERE is_standard_sale = TRUE
      AND customer_id IS NOT NULL
    GROUP BY customer_id, invoice_no
),
customer_order_analysis AS (
    SELECT
        customer_id,
        invoice_no,
        invoice_date,
        invoice_value,

        AVG(invoice_value) OVER (
            PARTITION BY customer_id
        ) AS customer_average_order_value

    FROM invoice_totals
)
SELECT
    customer_id,
    invoice_no,
    invoice_date,
    ROUND(invoice_value, 2) AS invoice_value,

    ROUND(customer_average_order_value, 2)
        AS average_order_value,

    ROUND(
        invoice_value - customer_average_order_value,
        2
    ) AS difference_from_average

FROM customer_order_analysis
WHERE customer_id = 17850
ORDER BY invoice_date;
