WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', invoice_date)::DATE AS sales_month,
        SUM(line_amount) AS revenue
    FROM day13_online_retail_cleaned
    WHERE is_standard_sale = TRUE
    GROUP BY DATE_TRUNC('month', invoice_date)
),
monthly_comparison AS (
    SELECT
        sales_month,
        revenue,

        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM monthly_revenue
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(revenue - previous_month_revenue, 2)
        AS revenue_change,

    ROUND(
        ((revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0)) * 100,
        2
    ) AS growth_percentage

FROM monthly_comparison
ORDER BY sales_month;
