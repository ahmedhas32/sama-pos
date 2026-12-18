{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}

with c as (
    select * from {{ ref('int_sama__pos_weekly_latest') }}
    where dimension = 'city'
)
select week_start, code as city_code, n_transactions_k, value_k_sar
from c
where code <> 'TOTAL'