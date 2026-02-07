{{ config(materialized='table') }}

select * from {{ ref('Customers_202510070953') }}