WITH customers AS (
    SELECT * FROM {{ ref('stg_customers') }}
),
completed_orders AS (
    SELECT * FROM {{ ref('fct_orders') }}
    WHERE order_status = 'completed'
),
customer_metrics AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_completed_orders,
        SUM(net_cash_revenue) AS lifetime_cash_value,
        SUM(discount_amount) AS lifetime_discounts_used,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date
    FROM completed_orders
    GROUP BY 1
)

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    COALESCE(m.total_completed_orders, 0) AS total_completed_orders,
    COALESCE(m.lifetime_cash_value, 0) AS lifetime_cash_value,
    COALESCE(m.lifetime_discounts_used, 0) AS lifetime_discounts_used,
    CASE
        WHEN COALESCE(m.lifetime_cash_value, 0) >= 200 THEN 'Gold'
        WHEN COALESCE(m.lifetime_cash_value, 0) >= 100 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier,
    m.first_order_date,
    m.last_order_date
FROM customers c
LEFT JOIN customer_metrics m ON c.customer_id = m.customer_id