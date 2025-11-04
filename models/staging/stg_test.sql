{{ config(materialized='view') }}

select
  store::int as store,
  dept::int as dept,
  CAST(date AS DATE) as date,
  case when lower(isholiday::text) in ('true','t','1','yes') then true else false end as is_holiday
from {{ source('public','test') }}