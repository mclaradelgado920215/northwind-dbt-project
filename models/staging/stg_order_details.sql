{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_order_details') }}
)

select
    orderid as order_id,
    productid as product_id,
    unitprice::float as unit_price,
    quantity::int as quantity,
    discount::float as discount,
    (unitprice * quantity) as gross_amount,
    (unitprice * quantity * discount) as discount_amount,
    (unitprice * quantity * (1 - discount)) as net_amount
from source