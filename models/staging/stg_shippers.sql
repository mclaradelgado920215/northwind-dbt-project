{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_shippers') }}
)

select
    shipperid as shipper_id,
    initcap(companyname) as company_name,
    phone
from source