WITH customer_lifetime_spending AS (
    SELECT
        customer_id,
        SUM(line_amount) AS lifetime_spending,
        COUNT(DISTINCT invoice_no) AS total_orders
    FROM day13_online_retail_cleaned
    WHERE is_standard_sale = TRUE
      AND customer_id IS NOT NULL
    GROUP BY customer_id
),
customer_ranking AS (
    SELECT
        customer_id,
        lifetime_spending,
        total_orders,

        DENSE_RANK() OVER (
            ORDER BY lifetime_spending DESC
        ) AS spending_rank

    FROM customer_lifetime_spending
)
SELECT *
FROM customer_ranking
ORDER BY spending_rank
LIMIT 10;

