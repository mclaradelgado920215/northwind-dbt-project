{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_customers') }}
)

select
    customerid as customer_id,
    initcap(companyname) as company_name,
    initcap(contactname) as contact_name,
    contacttitle as contact_title,    
    address,
    initcap(
        case 
            when lower(city) like 'Mxico%' then 'México D.F.'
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
    fax
from source