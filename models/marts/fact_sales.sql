{{ config(materialized='incremental', unique_key='id') }}

with base as (
    select
        md5(concat(store::text, '|', dept::text, '|', date::text)) as id,
        store,
        dept,
        date,
        weekly_sales,
        is_holiday
    from {{ ref('stg_train') }}
),

with_store_keys as (
    select
        base.*,
        ds.store_key
    from base
    left join {{ ref('dim_store') }} ds
        on base.store = ds.store
)

select
  id,
  store_key,
  dept,
  date,
  date_trunc('week', date)::date as week_start,
  weekly_sales,
  is_holiday,
  current_timestamp as loaded_at
from with_store_keys

{% if is_incremental() %}
  where date > (select max(date) from {{ this }})
{% endif %}