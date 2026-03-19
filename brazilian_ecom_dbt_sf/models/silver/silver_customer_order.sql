{% set tables = [
    {
        "table": "bronze.bronze_orders",
        "columns": "bronze_orders.*",
        "alias": "bronze_orders"
    },
    {
        "table": "bronze.bronze_order_items",
        "columns": "bronze_order_items.product_id, bronze_order_items.price, bronze_order_items.freight_value",
        "alias": "bronze_order_items",
        "join_condition": "bronze_orders.order_id = bronze_order_items.order_id"
    },
    {
        "table": "bronze.bronze_customers",
        "columns": "bronze_customers.customer_city, bronze_customers.customer_state",
        "alias": "bronze_customers",
        "join_condition": "bronze_orders.customer_id = bronze_customers.customer_id"
    }
] %}

select
{% for table in tables %}
  {{ table.columns }}{% if not loop.last %}, {% endif %}
{% endfor %}
from {{ tables[0].table }} as {{ tables[0].alias }}
{% for table in tables[1:] %}
  left join {{ table.table }} as {{ table.alias }}
    on {{ table.join_condition }}
{% endfor %}