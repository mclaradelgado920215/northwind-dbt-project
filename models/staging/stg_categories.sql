{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_categories') }}
)
select
    CategoryID as category_id,
    CategoryName as category_name,
    Description as category_description
from source