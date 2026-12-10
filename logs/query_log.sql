-- created_at: 2026-12-10T06:08:16.301126100+00:00
-- finished_at: 2026-12-10T06:08:16.304655600+00:00
-- elapsed: 3ms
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

-- created_at: 2026-12-10T06:08:16.306294200+00:00
-- finished_at: 2026-12-10T06:08:16.307952500+00:00
-- elapsed: 1ms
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

-- created_at: 2026-12-10T06:08:16.308688700+00:00
-- finished_at: 2026-12-10T06:08:16.309316300+00:00
-- elapsed: 627us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    
        create schema if not exists "sama_pos"."main"
    ;

-- created_at: 2026-12-10T06:08:16.315851400+00:00
-- finished_at: 2026-12-10T06:08:16.325788900+00:00
-- elapsed: 9ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: get_relation > list_relations call
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'main' AND lower(table_catalog) = lower('sama_pos');

-- created_at: 2026-12-10T06:08:16.332000600+00:00
-- finished_at: 2026-12-10T06:08:16.338683200+00:00
-- elapsed: 6ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "seed.sama_pos.name_mapping", "profile_name": "sama_pos", "target_name": "dev"} */
truncate table "sama_pos"."main"."name_mapping";

-- created_at: 2026-12-10T06:08:16.344464600+00:00
-- finished_at: 2026-12-10T06:08:16.356074+00:00
-- elapsed: 11ms
-- outcome: success
-- dialect: duckdb
-- node_id: seed.sama_pos.name_mapping
-- query_id: not available
-- desc: add_query adapter call

          COPY "sama_pos"."main"."name_mapping" FROM 'C:\Users\user\Downloads\sama_pos\seeds/name_mapping.csv' (FORMAT CSV, HEADER TRUE, DELIMITER ',')
        ;

-- created_at: 2026-12-10T06:08:16.382552700+00:00
-- finished_at: 2026-12-10T06:08:16.383571900+00:00
-- elapsed: 1ms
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

-- created_at: 2026-12-10T06:08:16.382264600+00:00
-- finished_at: 2026-12-10T06:08:16.383579200+00:00
-- elapsed: 1ms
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

-- created_at: 2026-12-10T06:08:16.384360500+00:00
-- finished_at: 2026-12-10T06:08:16.389769800+00:00
-- elapsed: 5ms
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

-- created_at: 2026-12-10T06:08:16.394650300+00:00
-- finished_at: 2026-12-10T06:08:16.396823+00:00
-- elapsed: 2ms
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

-- created_at: 2026-12-10T06:08:16.416597100+00:00
-- finished_at: 2026-12-10T06:08:16.423611300+00:00
-- elapsed: 7ms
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

-- created_at: 2026-12-10T06:08:16.426919500+00:00
-- finished_at: 2026-12-10T06:08:16.428100400+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows" rename to "stg_sama__pos_report_rows__dbt_backup";

-- created_at: 2026-12-10T06:08:16.430080700+00:00
-- finished_at: 2026-12-10T06:08:16.431219700+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows__dbt_tmp" rename to "stg_sama__pos_report_rows";

-- created_at: 2026-12-10T06:08:16.435532700+00:00
-- finished_at: 2026-12-10T06:08:16.436916900+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."stg_sama__pos_report_rows__dbt_backup" cascade
    ;

-- created_at: 2026-12-10T06:08:16.459494800+00:00
-- finished_at: 2026-12-10T06:08:16.471212800+00:00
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

-- created_at: 2026-12-10T06:08:16.474942500+00:00
-- finished_at: 2026-12-10T06:08:16.489803900+00:00
-- elapsed: 14ms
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

-- created_at: 2026-12-10T06:08:16.456861500+00:00
-- finished_at: 2026-12-10T06:08:16.586526100+00:00
-- elapsed: 129ms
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

-- created_at: 2026-12-10T06:08:16.472964+00:00
-- finished_at: 2026-12-10T06:08:16.643412500+00:00
-- elapsed: 170ms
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

-- created_at: 2026-12-10T06:08:16.544310800+00:00
-- finished_at: 2026-12-10T06:08:16.675934200+00:00
-- elapsed: 131ms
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

-- created_at: 2026-12-10T06:08:16.656618900+00:00
-- finished_at: 2026-12-10T06:08:16.756865100+00:00
-- elapsed: 100ms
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

-- created_at: 2026-12-10T06:08:16.767933500+00:00
-- finished_at: 2026-12-10T06:08:16.776229400+00:00
-- elapsed: 8ms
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
on t.name_key = d.name_key
where t.is_total = false) group by dimension ,week_start , parent_code , code
  );
;

-- created_at: 2026-12-10T06:08:16.780193500+00:00
-- finished_at: 2026-12-10T06:08:16.781743300+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest" rename to "int_sama__pos_weekly_latest__dbt_backup";

-- created_at: 2026-12-10T06:08:16.785776+00:00
-- finished_at: 2026-12-10T06:08:16.788981600+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" rename to "int_sama__pos_weekly_latest";

-- created_at: 2026-12-10T06:08:16.795840+00:00
-- finished_at: 2026-12-10T06:08:16.797363500+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_backup" cascade
    ;

-- created_at: 2026-12-10T06:08:16.820243600+00:00
-- finished_at: 2026-12-10T06:08:16.922998300+00:00
-- elapsed: 102ms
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

