{{ config(materialized='table') }}

select * from {{ ref('Employees_202510070953') }}