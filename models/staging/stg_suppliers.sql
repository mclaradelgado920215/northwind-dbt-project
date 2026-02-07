{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_suppliers') }}
)

select
    -- 1. IDs y Nombres (Formato profesional)
    supplierid as supplier_id,
    initcap(companyname) as company_name,
    initcap(contactname) as contact_name,
    contacttitle as contact_title,
    address,
    initcap(
        case 
            when lower(city) like 'mxico%' then 'México D.F.'
            else city 
        end
    ) as city,
        case 
        when region is null then 'N/A'
        else upper(region)
    end as region, 
    postalcode as postal_code,
    initcap(country) as country,
    phone,
    fax,
    homepage as home_page,
from source