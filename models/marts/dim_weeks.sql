{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}


with weeks as (
    select cast(w as date) as week_start
    from generate_series(date '2020-11-29', date '2026-12-27', interval 7 day) as t(w)
),

seasons as (
    select w.week_start, s.season_code, s.season_en, s.season_ar, s.priority
    from weeks w
    join {{ ref('saudi_seasons') }} s
      on s.start_date <= w.week_start + 6
     and s.end_date   >= w.week_start
    -- the week holds at least 4 days of the season, or all of a short one (Eid, National Day)
    where least(w.week_start + 6, s.end_date) - greatest(w.week_start, s.start_date) + 1
          >= least(4, s.end_date - s.start_date + 1)
)

select w.week_start,
       w.week_start + 6                          as week_end,
       coalesce(s.season_code, 'REGULAR')        as season_code,
       coalesce(s.season_en, 'Regular week')     as season_en,
       coalesce(s.season_ar, 'أسبوع عادي')       as season_ar
from weeks w
left join seasons s using (week_start)
qualify row_number() over (partition by w.week_start order by s.priority nulls last) = 1