{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_products') }}
)

select
    productid as product_id,
    supplierid as supplier_id,
    categoryid as category_id,
    initcap(productname) as product_name,
    quantityperunit as quantity_per_unit,
    unitprice::float as unit_price,
    unitsinstock::int as units_in_stock,
    case 
        when unitprice >= 50 then 'Premium'
        when unitprice >= 20 then 'Mid-Range'
        else 'Budget'
    end as price_segment,
    case 
        when unitsinstock = 0 then 'Out of Stock'
        when unitsinstock <= 10 then 'Critical Stock'
        when unitsinstock <= 20 then 'Low Stock'
        else 'Healthy Stock'
    end as inventory_status

from source