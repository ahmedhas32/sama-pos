{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}

with c as (
    select * from {{ ref('int_sama__pos_weekly_latest') }}
)

select
    c.dimension, c.week_start, c.code, c.parent_code,
coalesce(m.name_en_std, cr.city_en, c.code)   as name_en,
coalesce(m.name_ar_std, cr.city_ar, c.code)   as name_ar,
    c.n_transactions_k, c.value_k_sar, cr.region_code,cr.region_en,cr.region_ar ,
    c.code = 'TOTAL'                    as is_total,
    case when c.dimension = 'city'      then null
         when c.code = 'TOTAL'          then 0
         when c.parent_code is null     then 1
         else 2 end                     as activity_level,
    c.dimension = 'activity'
      and c.code <> 'TOTAL'
      and not exists (select 1 from c k
                      where k.parent_code = c.code
                        and k.week_start  = c.week_start) as is_leaf

from c
left join (select distinct code, name_en_std, name_ar_std 
           from {{ ref('name_mapping') }}) m
    on c.code = m.code 
        left join (select distinct city_code, city_en, city_ar, region_code, region_en, region_ar
           from {{ ref('city_region') }}) cr
    on c.dimension = 'city' and c.code = cr.city_code