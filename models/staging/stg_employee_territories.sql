{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_employee_territories') }}
)
select
    EmployeeID as employee_id,
    TerritoryID as territory_id
from source