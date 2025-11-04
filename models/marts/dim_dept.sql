{{ config(materialized='table') }}

with depts as (
  select distinct dept
  from {{ ref('stg_train') }}
)

select
  row_number() over (order by dept) as dept_key,
  dept
from depts