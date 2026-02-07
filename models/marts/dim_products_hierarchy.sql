{{ config(materialized='table') }}

with source as (
    select * from {{ ref('stg_products') }}
)

select
    product_id,
    supplier_id,
    category_id
from source