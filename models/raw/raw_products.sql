{{ config(materialized='table') }}

select * from {{ ref('Products_202510070953') }}