-- models/marts/fct_pos_weekly_level1.sql
select *  exclude (parent_code)
from {{ ref('int_sama__pos_weekly_latest') }}
where parent_code is null