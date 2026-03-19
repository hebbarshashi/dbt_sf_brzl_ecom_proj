SELECT
    DATE(order_purchase_timestamp) AS order_date,
    SUM(total_amount) AS revenue
FROM {{ ref('fct_orders') }}
GROUP BY 1