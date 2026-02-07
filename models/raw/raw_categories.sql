{{ config(materialized='table') }}

select * from {{ ref('Categories_202510070952') }}