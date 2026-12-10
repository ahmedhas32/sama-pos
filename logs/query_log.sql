-- created_at: 2026-12-10T08:34:53.226893300+00:00
-- finished_at: 2026-12-10T08:34:53.228245700+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select schema_name
    from system.information_schema.schemata
    
    where lower(catalog_name) = '"sama_pos"'
    
  
  ;

-- created_at: 2026-12-10T08:34:53.228911700+00:00
-- finished_at: 2026-12-10T08:34:53.229454700+00:00
-- elapsed: 543us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
        select type from duckdb_databases()
        where lower(database_name)='sama_pos'
        and type='sqlite'
    
  ;

-- created_at: 2026-12-10T08:34:53.229710500+00:00
-- finished_at: 2026-12-10T08:34:53.229979400+00:00
-- elapsed: 268us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    
        create schema if not exists "sama_pos"."main"
    ;

-- created_at: 2026-12-10T08:34:53.237781400+00:00
-- finished_at: 2026-12-10T08:34:53.242277100+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: get_relation > list_relations call
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'main' AND lower(table_catalog) = lower('sama_pos');

-- created_at: 2026-12-10T08:34:53.246504100+00:00
-- finished_at: 2026-12-10T08:34:53.249747600+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "seed.sama_pos.name_mapping", "profile_name": "sama_pos", "target_name": "dev"} */
truncate table "sama_pos"."main"."name_mapping";

-- created_at: 2026-12-10T08:34:53.254217500+00:00
-- finished_at: 2026-12-10T08:34:53.261996600+00:00
-- elapsed: 7ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: add_query adapter call

          COPY "sama_pos"."main"."name_mapping" FROM 'C:\Users\user\Downloads\sama_pos\seeds/name_mapping.csv' (FORMAT CSV, HEADER TRUE, DELIMITER ',')
        ;

-- created_at: 2026-12-10T08:34:53.310607300+00:00
-- finished_at: 2026-12-10T08:34:53.314562100+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_name_mapping_name_key.3db5fdf3a1
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_name_mapping_name_key.3db5fdf3a1", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select name_key
from "sama_pos"."main"."name_mapping"
where name_key is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.310669700+00:00
-- finished_at: 2026-12-10T08:34:53.314577+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_name_mapping_code.ed851052e0
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_name_mapping_code.ed851052e0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select code
from "sama_pos"."main"."name_mapping"
where code is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.311672400+00:00
-- finished_at: 2026-12-10T08:34:53.315043200+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.unique_name_mapping_name_key.828af7c0ef
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.unique_name_mapping_name_key.828af7c0ef", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    name_key as unique_field,
    count(*) as n_records

from "sama_pos"."main"."name_mapping"
where name_key is not null
group by name_key
having count(*) > 1



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.315929700+00:00
-- finished_at: 2026-12-10T08:34:53.321681500+00:00
-- elapsed: 5ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */

  
  create view "sama_pos"."main"."stg_sama__pos_report_rows__dbt_tmp" as (
    with source as (

    select * from "sama_pos"."raw"."sama_pdf_pos_all"

),

renamed as (

    select
        -- keys
        dimension                                               as dimension_reported,
        case when dimension = 'sector' then 'activity'
             else dimension end                                 as dimension,
        trim(regexp_replace(
            regexp_replace(lower(trim(name_en)), '\(cid:\d+\)|\bcid\b', '', 'g'),
            '\s+', ' ', 'g'))                                   as name_key,
        trim(name_en)                                           as name_en,
        trim(name_ar)                                           as name_ar,
        cast(week_start as date)                                as week_start,
        cast(week_end as date)                                  as week_end,

        -- measures (as reported: thousands)
        cast(n_transactions_k as double)                        as n_transactions_k,
        cast(value_k_sar as double)                             as value_k_sar,

        -- flags & lineage
        lower(trim(name_en)) = 'total'                          as is_total,
        source_file,
        cast(row_no as integer)                                 as row_no,
        cast(report_date as date)                               as report_date

    from source

),

others_split as (

    select
        * replace (
            case when name_key = 'others'
                  and lag(name_key) over (
                        partition by source_file, dimension, week_start
                        order by row_no)
                      in ('freight transport & postal & courier services',
                          'maintenance & repair of vehicles',
                          'trade of vehicles & spare parts',
                          'auto & equipment rentals',
                          'airlines')
                 then 'transport others'
                 else name_key end as name_key
        )
    from renamed

)

select
    *,
    source_file || '|' || dimension || '|' || name_key || '|' || cast(week_start as varchar) as report_row_id
from others_split
  );
;

-- created_at: 2026-12-10T08:34:53.326540+00:00
-- finished_at: 2026-12-10T08:34:53.332013200+00:00
-- elapsed: 5ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.relationships_name_mapping_parent_code__code__ref_name_mapping_.d0b4f4bcf9
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.relationships_name_mapping_parent_code__code__ref_name_mapping_.d0b4f4bcf9", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with child as (
    select parent_code as from_field
    from "sama_pos"."main"."name_mapping"
    where parent_code is not null
),

parent as (
    select code as to_field
    from "sama_pos"."main"."name_mapping"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.330510900+00:00
-- finished_at: 2026-12-10T08:34:53.334526900+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows" rename to "stg_sama__pos_report_rows__dbt_backup";

-- created_at: 2026-12-10T08:34:53.336886+00:00
-- finished_at: 2026-12-10T08:34:53.338012800+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows__dbt_tmp" rename to "stg_sama__pos_report_rows";

-- created_at: 2026-12-10T08:34:53.341149+00:00
-- finished_at: 2026-12-10T08:34:53.343143600+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."stg_sama__pos_report_rows__dbt_backup" cascade
    ;

-- created_at: 2026-12-10T08:34:53.365953700+00:00
-- finished_at: 2026-12-10T08:34:53.374251400+00:00
-- elapsed: 8ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.accepted_values_stg_sama__pos_report_rows_dimension__activity__city.d5e4a9df49
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.accepted_values_stg_sama__pos_report_rows_dimension__activity__city.d5e4a9df49", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        dimension as value_field,
        count(*) as n_records

    from "sama_pos"."main"."stg_sama__pos_report_rows"
    group by dimension

)

select *
from all_values
where value_field not in (
    'activity','city'
)



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.365911+00:00
-- finished_at: 2026-12-10T08:34:53.376981100+00:00
-- elapsed: 11ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_stg_sama__pos_report_rows_week_start.8d7b853aa7
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_stg_sama__pos_report_rows_week_start.8d7b853aa7", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select week_start
from "sama_pos"."main"."stg_sama__pos_report_rows"
where week_start is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.361203+00:00
-- finished_at: 2026-12-10T08:34:53.449301900+00:00
-- elapsed: 88ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_stg_sama__pos_report_rows_report_row_id.f921879999
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_stg_sama__pos_report_rows_report_row_id.f921879999", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select report_row_id
from "sama_pos"."main"."stg_sama__pos_report_rows"
where report_row_id is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.367612400+00:00
-- finished_at: 2026-12-10T08:34:53.449302100+00:00
-- elapsed: 81ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_stg_sama__pos_report_rows_value_k_sar.2d217b3276
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_stg_sama__pos_report_rows_value_k_sar.2d217b3276", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select value_k_sar
from "sama_pos"."main"."stg_sama__pos_report_rows"
where value_k_sar is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.386721900+00:00
-- finished_at: 2026-12-10T08:34:53.507452200+00:00
-- elapsed: 120ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.assert_no_large_revisions
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.assert_no_large_revisions", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
with first_vs_latest as (
    select dimension, name_key, week_start,
           arg_min(value_k_sar, report_date) as value_first,
           arg_max(value_k_sar, report_date) as value_latest,
           count(*)                          as n_reports
    from "sama_pos"."main"."stg_sama__pos_report_rows" 
    group by all
)

select * from (
select *,
       round(100 * (value_latest / nullif(value_first, 0) - 1), 2) as revision_pct
from first_vs_latest
where value_first <> value_latest)
where abs(revision_pct) > 0


  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.386626+00:00
-- finished_at: 2026-12-10T08:34:53.513621700+00:00
-- elapsed: 126ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.assert_new_design
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.assert_new_design", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
with first_vs_latest as (
    select dimension, name_key, week_start,
           arg_min(value_k_sar, report_date) as value_first,
           arg_max(value_k_sar, report_date) as value_latest,
           count(*)                          as n_reports
    from "sama_pos"."main"."stg_sama__pos_report_rows" where name_key = 'total'
    group by all
)

select * from (
select *,
       round(100 * (value_latest / nullif(value_first, 0) - 1), 2) as revision_pct
from first_vs_latest
where value_first <> value_latest)
where abs(revision_pct) > 0
  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.522262700+00:00
-- finished_at: 2026-12-10T08:34:53.526179200+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

  
  create view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" as (
    with interm as (select
    * exclude (dimension_reported),
    dimension || '|' || name_key || '|' || cast(week_start as varchar) as pos_week_id
from "sama_pos"."main"."stg_sama__pos_report_rows"
qualify report_date = max(report_date) over (partition by dimension, week_start) )

select dimension ,week_start ,  parent_code , code , sum(n_transactions_k) as n_transactions_k , sum(value_k_sar) as value_k_sar 
from (
select t.dimension , t.name_key , t.week_start , t.week_end , t.n_transactions_k , t.value_k_sar , d.parent_code,  case when t.dimension = 'city' then t.name_key else d.code end as code
from interm t left join "sama_pos"."main"."name_mapping" as d 
on t.name_key = d.name_key) group by dimension ,week_start , parent_code , code
  );
;

-- created_at: 2026-12-10T08:34:53.530948800+00:00
-- finished_at: 2026-12-10T08:34:53.532458200+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest" rename to "int_sama__pos_weekly_latest__dbt_backup";

-- created_at: 2026-12-10T08:34:53.534638100+00:00
-- finished_at: 2026-12-10T08:34:53.535719800+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" rename to "int_sama__pos_weekly_latest";

-- created_at: 2026-12-10T08:34:53.538494100+00:00
-- finished_at: 2026-12-10T08:34:53.539645900+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_backup" cascade
    ;

-- created_at: 2026-12-10T08:34:53.556997500+00:00
-- finished_at: 2026-12-10T08:34:53.666925700+00:00
-- elapsed: 109ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.unique_int_sama__pos_weekly_latest_dimension_code_week_start.b9a23736e9
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.unique_int_sama__pos_weekly_latest_dimension_code_week_start.b9a23736e9", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    dimension || '|' || code || '|' || week_start as unique_field,
    count(*) as n_records

from "sama_pos"."main"."int_sama__pos_weekly_latest"
where dimension || '|' || code || '|' || week_start is not null
group by dimension || '|' || code || '|' || week_start
having count(*) > 1



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-10T08:34:53.567852400+00:00
-- finished_at: 2026-12-10T08:34:53.689202800+00:00
-- elapsed: 121ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.assert_parts_equal_total
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.assert_parts_equal_total", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  

with c as (
    select * from "sama_pos"."main"."int_sama__pos_weekly_latest"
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
  
  
      
    ) dbt_internal_test;

