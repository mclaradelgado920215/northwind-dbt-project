{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_territories') }}
)

select
    territoryid as territory_id,
    regionid as region_id,
    initcap(trim(territorydescription)) as territory_description,
from source