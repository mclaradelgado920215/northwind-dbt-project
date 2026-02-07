{{ config(materialized='table') }}

select * from {{ ref('Suppliers_202510070954') }}