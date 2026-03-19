SELECT DISTINCT
    product_id,
    product_category_name
FROM {{ ref('bronze_products') }}