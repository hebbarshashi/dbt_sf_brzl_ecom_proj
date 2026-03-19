SELECT
    order_id,
    customer_id,
    order_purchase_timestamp,
    SUM(price + freight_value) AS total_amount
FROM {{ ref('silver_order_item_enriched') }}
GROUP BY 1,2,3