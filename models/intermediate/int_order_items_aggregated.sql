SELECT
    order_id,
    COUNT(order_item_id) AS total_items_rows,
    SUM(quantity) AS total_units,
    SUM(line_total) AS order_items_total
FROM {{ ref('stg_order_items') }}
GROUP BY 1