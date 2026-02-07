{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_region') }}
)

select
    regionid as region_id,
    initcap(
        trim(
            case 
                when lower(trim(regiondescription)) = 'westerns' then 'Western'
                else regiondescription 
            end
        )
    ) as region_description,
    case 
        when lower(trim(regiondescription)) like 'east%' then 'EST'
        when lower(trim(regiondescription)) like 'west%' then 'WST'
        when lower(trim(regiondescription)) like 'north%' then 'NRT'
        when lower(trim(regiondescription)) like 'south%' then 'SUR'
        else 'OTR'
    end as region_code

from source