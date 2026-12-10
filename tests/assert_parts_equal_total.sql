{{ config(severity='warn') }}

with c as (
    select * from {{ ref('int_sama__pos_weekly_latest') }}
),

activity_leaves as (
    select week_start, sum(value_k_sar) as v
    from c
    where dimension = 'activity'
      and code <> 'TOTAL'
      and not exists (
          select 1 from c k
          where k.dimension   = 'activity'
            and k.parent_code = c.code
            and k.week_start  = c.week_start
      )
    group by 1
),

cities as (
    select week_start, sum(value_k_sar) as v
    from c
    where dimension = 'city' and code <> 'total'
    group by 1
),


totals as (
    select week_start, value_k_sar as total
    from c
    where dimension = 'activity' and code = 'TOTAL'
)

select t.week_start, t.total,
       a.v  as activity_sum,
       ci.v as city_sum,
       round(100 * (a.v  / t.total - 1), 2) as activity_gap_pct,
       round(100 * (ci.v / t.total - 1), 2) as city_gap_pct
from totals t
left join activity_leaves a  using (week_start)
left join cities          ci using (week_start)
where a.v is null or ci.v is null
   or abs(a.v  / t.total - 1) > 0.005
   or abs(ci.v / t.total - 1) > 0.005