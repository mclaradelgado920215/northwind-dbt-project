{{ config(materialized='table') }}

select * from {{ ref('CustomerCustomerDemo_202510070953') }}