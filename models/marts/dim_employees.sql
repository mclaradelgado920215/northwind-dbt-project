{{ config(materialized='table') }}

with employees as (
    select * from {{ ref('stg_employees') }}
)

select
    employee_id,
    full_name,
    title_of_courtesy,
    job_title,
    birth_date,
    hire_date,
    address,
    city,
    region_name,
    postal_code,
    country,
    homephone as home_phone,
    extension,
    notes,
    reportsto as reports_to,
    photopath as photo_path,
    salary

from employees