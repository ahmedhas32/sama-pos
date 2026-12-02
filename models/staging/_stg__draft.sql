select name_key, min(week_start) as first_week, max(week_start) as last_week, count(*) as n
from {{ ref('stg_sama__pos_report_rows') }}
where dimension = 'activity'
group by 1
order by 2, 1