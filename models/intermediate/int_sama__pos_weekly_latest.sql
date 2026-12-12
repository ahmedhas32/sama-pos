with interm as (select
    * exclude (dimension_reported),
    dimension || '|' || name_key || '|' || cast(week_start as varchar) as pos_week_id
from {{ ref('stg_sama__pos_report_rows') }}
qualify report_date = max(report_date) over (partition by dimension, week_start) )

select dimension ,week_start ,  parent_code , code , sum(n_transactions_k) as n_transactions_k , sum(value_k_sar) as value_k_sar 
from (
select t.dimension , t.name_key , t.week_start , t.week_end , t.n_transactions_k , t.value_k_sar , d.parent_code, case when t.dimension = 'city' then cr.city_code else d.code end as code
from interm t
left join {{ ref('name_mapping') }} d
    on t.dimension = 'activity' and t.name_key = d.name_key
left join {{ ref('city_region') }} cr
    on t.dimension = 'city' and t.name_key = cr.city_key) group by dimension ,week_start , parent_code , code
