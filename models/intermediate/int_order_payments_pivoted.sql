WITH payments AS (
    SELECT * FROM {{ ref('stg_payments') }}
    WHERE payment_status = 'success'
)

SELECT
    order_id,
    SUM(CASE WHEN payment_method IN ('credit_card', 'debit_card', 'upi') THEN payment_amount ELSE 0 END) AS cash_paid,
    SUM(CASE WHEN payment_method IN ('coupon', 'gift_card') THEN payment_amount ELSE 0 END) AS discount_or_credit_used,
    SUM(payment_amount) AS total_payment_amount
FROM payments
GROUP BY 1