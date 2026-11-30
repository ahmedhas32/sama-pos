select
    *,
    dimension || '|' || name_key || '|' || cast(week_start as varchar) as pos_week_id
from {{ ref('stg_sama__pos_report_rows') }}
qualify row_number() over (
    partition by dimension, name_key, week_start
    order by report_date desc
) = 1