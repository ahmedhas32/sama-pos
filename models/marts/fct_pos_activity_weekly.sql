{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}

with c as (
    select * from {{ ref('int_sama__pos_weekly_latest') }}
    where dimension = 'activity'
)
select week_start, code as activity_code, n_transactions_k, value_k_sar
from c
where code <> 'TOTAL'
  and not exists (select 1 from c k
                  where k.parent_code = c.code
                    and k.week_start  = c.week_start)