SELECT
    payment_id,
    order_id,
    LOWER(payment_method) AS payment_method,
    amount AS payment_amount,
    LOWER(payment_status) AS payment_status
FROM {{ source('raw_ecommerce', 'PAYMENTS') }}