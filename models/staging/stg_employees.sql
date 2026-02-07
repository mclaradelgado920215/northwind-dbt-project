{{ config(materialized='view') }}

with source as (
    select * from {{ ref('raw_employees') }}
)
select
    employeeid as employee_id,
    firstname || ' ' || lastname as full_name,
    titleofcourtesy as title_of_courtesy,
    title as job_title,
    birthdate::date as birth_date,
    hiredate::date as hire_date,
    Address as address,
    PostalCode as postal_code,
    City as city,
    case 
        when region is null then 'N/A' 
        else region 
    end as region_name,
    country,
    HomePhone,Extension,Notes,ReportsTo,PhotoPath,Salary
from source