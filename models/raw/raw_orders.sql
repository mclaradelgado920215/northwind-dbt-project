{{ config(materialized='table') }}

select * from {{ ref('Orders_202510070953') }}