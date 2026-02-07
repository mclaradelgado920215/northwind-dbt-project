{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_customer_customer_demo') }}
)
select
    CustomerID as customer_id,
    CustomerTypeID as customer_type_id
from source