{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_orders') }}
)

select
    orderid as order_id,
    customerid as customer_id,
    employeeid as employee_id,
    shipvia as shipper_id,
    orderdate::date as order_date,
    requireddate::date as required_date,
    shippeddate::date as shipped_date,
    freight as freight_cost,
    initcap(shipname) as ship_name,
    shipaddress as ship_address,
    initcap(
        case 
            when lower(shipcity) like 'mxico%' then 'México D.F.'
            else shipcity 
        end
    ) as ship_city,
    case 
        when shipregion is null then 'N/A'
        else upper(shipregion)
    end as ship_region,    
    shippostalcode as ship_postal_code,
    initcap(shipcountry) as ship_country,
    datediff('day', orderdate, shippeddate) as days_to_ship,
    case 
        when shippeddate is null then 'Not Shipped'
        when shippeddate > requireddate then 'Late'
        else 'On Time'
    end as delivery_performance

from source