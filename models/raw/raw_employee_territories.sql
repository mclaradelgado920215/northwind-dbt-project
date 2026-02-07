{{ config(materialized='table') }}

select * from {{ ref('EmployeeTerritories_202510070953') }}