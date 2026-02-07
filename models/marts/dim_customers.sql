{{ config(materialized='table') }}

with customers as (
    select * from {{ ref('stg_customers') }}
),

customer_demo as (
    -- Unimos las dos tablas de demografía
    select 
        b.customer_id,
        b.customer_type_id,
        d.customer_description
    from {{ ref('stg_customer_customer_demo') }} b
    left join {{ ref('stg_customer_demographics') }} d 
        on b.customer_type_id = d.customer_type_id
)

select
    c.*,
    cd.customer_type_id,
    cd.customer_description
from customers c
left join customer_demo cd on c.customer_id = cd.customer_id