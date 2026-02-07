{{ config(materialized='table') }}

with orders as (
    select * from {{ ref('stg_orders') }}
),

order_details as (
    select * from {{ ref('stg_order_details') }}
)

select
    od.order_id,
    o.customer_id,
    o.employee_id,
    od.product_id,
    o.shipper_id,
    o.order_date,
    o.shipped_date,
    o.ship_city,
    o.ship_country,
    od.unit_price,
    od.quantity,
    od.discount,
    od.gross_amount,
    od.discount_amount,
    od.net_amount,
    o.freight_cost,
    o.days_to_ship,
    o.delivery_performance

from order_details od
left join orders o 
    on od.order_id = o.order_id