{{ config(materialized='view') }}

select
  store::int as store,
  type,
  size::int as size
from {{ source('public','stores') }}