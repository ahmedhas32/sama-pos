{{ config(severity='warn') }}
with first_vs_latest as (
    select dimension, name_key, week_start,
           arg_min(value_k_sar, report_date) as value_first,
           arg_max(value_k_sar, report_date) as value_latest,
           count(*)                          as n_reports
    from {{ ref('stg_sama__pos_report_rows') }} where name_key = 'total'
    group by all
)

select * from (
select *,
       round(100 * (value_latest / nullif(value_first, 0) - 1), 2) as revision_pct
from first_vs_latest
where value_first <> value_latest)
where abs(revision_pct) > 0
