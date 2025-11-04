{{ config(materialized='table') }}

with bounds as (
  select min(date) as min_date, max(date) as max_date
  from {{ ref('stg_train') }}
),

dates as (
  select generate_series(min_date, max_date, interval '1 day')::date as date
  from bounds
)

select
  date,
  extract(year from date)::int as year,
  extract(month from date)::int as month,
  extract(week from date)::int as week_of_year,
  to_char(date, 'Day') as day_name
from dates