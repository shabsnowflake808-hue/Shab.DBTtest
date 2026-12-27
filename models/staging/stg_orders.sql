SELECT
    order_id,
    user_id AS customer_id,
    order_date::DATE AS order_date,
    LOWER(status) AS order_status
FROM {{ source('raw_ecommerce', 'ORDERS1') }}