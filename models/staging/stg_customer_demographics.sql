{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_customer_demographics') }}
)
select
    CustomerTypeID as customer_type_id,
    CustomerDesc as customer_description
from source