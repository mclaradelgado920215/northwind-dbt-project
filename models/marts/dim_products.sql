{{ config(materialized='table') }}

with source as (
    select * from {{ ref('stg_products') }}
)

select
    product_id,
    product_name,
    quantity_per_unit,
    unit_price,
    units_in_stock,
    price_segment,
    inventory_status
from source