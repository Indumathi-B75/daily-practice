WITH customer_daily_sales AS (
    SELECT
        customer_id,
        invoice_date::DATE AS purchase_date,
        SUM(line_amount) AS daily_spending
    FROM day13_online_retail_cleaned
    WHERE is_standard_sale = TRUE
      AND customer_id IS NOT NULL
    GROUP BY customer_id, invoice_date::DATE
),
customer_analysis AS (
    SELECT
        customer_id,
        purchase_date,
        daily_spending,

        SUM(daily_spending) OVER (
            PARTITION BY customer_id
            ORDER BY purchase_date
        ) AS cumulative_spending,

        LAG(daily_spending) OVER (
            PARTITION BY customer_id
            ORDER BY purchase_date
        ) AS previous_day_spending

    FROM customer_daily_sales
)
SELECT *
FROM customer_analysis
WHERE customer_id = 17850
ORDER BY purchase_date;
