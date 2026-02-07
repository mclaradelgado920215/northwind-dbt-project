{{ config(materialized='table') }}

select * from {{ ref('Territories_202510070954') }}