SELECT
    order_item_id,
    order_id,
    product_id,
    quantity,
    item_price,
    (quantity * item_price) AS line_total
FROM {{ source('raw_ecommerce', 'ORDER_ITEMS') }}