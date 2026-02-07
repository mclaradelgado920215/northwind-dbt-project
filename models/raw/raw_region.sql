{{ config(materialized='table') }}

select * from {{ ref('Region_202510070954') }}