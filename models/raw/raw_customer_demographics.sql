{{ config(materialized='table') }}

select * from {{ ref('CustomerDemographics_202510070953') }}