with first_vs_latest as (
    select dimension, name_key, week_start,
           arg_min(value_k_sar, report_date) as value_first,
           arg_max(value_k_sar, report_date) as value_latest
    from {{ ref('int_sama__pos_weekly_latest') }}
    group by all
)
select * from first_vs_latest where value_first <> value_latest