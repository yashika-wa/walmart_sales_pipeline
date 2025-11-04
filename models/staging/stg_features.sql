{{ config(materialized='view') }}

with src as (
  select * from {{ source('public','features') }}
)

select
  store::int as store,
  CAST(date AS DATE) as date,
  temperature::numeric as temperature,
  fuel_price::numeric as fuel_price,
  markdown1::numeric as markdown1,
  markdown2::numeric as markdown2,
  markdown3::numeric as markdown3,
  markdown4::numeric as markdown4,
  markdown5::numeric as markdown5,
  cpi::numeric as cpi,
  unemployment::numeric as unemployment,
  case when lower(isholiday::text) in ('true','t','1','yes') then true else false end as is_holiday
from src