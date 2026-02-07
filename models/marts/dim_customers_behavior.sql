{{ config(materialized='view') }}

with orders as (
    select * from {{ ref('stg_orders') }}
)

select
    customer_id,
    min(order_date) as first_order_date,
    max(order_date) as last_order_date,
    count(order_id) as total_orders,
    sum(freight_cost) as total_freight_paid 
from orders
group by customer_id