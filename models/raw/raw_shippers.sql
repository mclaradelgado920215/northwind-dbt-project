{{ config(materialized='table') }}

select * from {{ ref('Shippers_202510070954') }}