{{ config(materialized='table') }}

with stores as (
  select distinct store, type, size
  from {{ ref('stg_stores') }}
)

select
  row_number() over (order by store) as store_key,
  store,
  type,
  size
from stores