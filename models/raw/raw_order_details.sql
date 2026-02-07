{{ config(materialized='table') }}

select * from {{ ref('_Order_Details__202510070953') }}