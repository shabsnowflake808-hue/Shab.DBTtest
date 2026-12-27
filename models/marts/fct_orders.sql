WITH orders AS (
    SELECT * FROM {{ ref('stg_orders') }}
),
items AS (
    SELECT * FROM {{ ref('int_order_items_aggregated') }}
),
payments AS (
    SELECT * FROM {{ ref('int_order_payments_pivoted') }}
)

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,
    COALESCE(i.total_units, 0) AS total_units,
    COALESCE(i.order_items_total, 0) AS order_items_total,
    COALESCE(p.cash_paid, 0) AS net_cash_revenue,
    COALESCE(p.discount_or_credit_used, 0) AS discount_amount,
    COALESCE(p.total_payment_amount, 0) AS total_payment_amount
FROM orders o
LEFT JOIN items i ON o.order_id = i.order_id
LEFT JOIN payments p ON o.order_id = p.order_id