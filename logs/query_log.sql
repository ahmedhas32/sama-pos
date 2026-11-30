-- created_at: 2026-11-30T08:54:53.332523900+00:00
-- finished_at: 2026-11-30T08:54:53.333981100+00:00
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

-- created_at: 2026-11-30T08:54:53.334741+00:00
-- finished_at: 2026-11-30T08:54:53.335390800+00:00
-- elapsed: 649us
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

-- created_at: 2026-11-30T08:54:53.335684400+00:00
-- finished_at: 2026-11-30T08:54:53.335989900+00:00
-- elapsed: 305us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    
        create schema if not exists "sama_pos"."main"
    ;

-- created_at: 2026-11-30T08:54:53.375462200+00:00
-- finished_at: 2026-11-30T08:54:53.379700200+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: get_relation > list_relations call
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'main' AND lower(table_catalog) = lower('sama_pos');

-- created_at: 2026-11-30T08:54:53.386075800+00:00
-- finished_at: 2026-11-30T08:54:53.390209800+00:00
-- elapsed: 4ms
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
        dimension,
        regexp_replace(lower(trim(name_en)), '\s+', ' ', 'g')  as name_key,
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
        cast(report_date as date)                               as report_date

    from source

)

select
    *,
    dimension || '|' || name_key || '|' || cast(week_start as varchar) as pos_week_id
from renamed
  );
;

-- created_at: 2026-11-30T08:54:53.393372200+00:00
-- finished_at: 2026-11-30T08:54:53.394970300+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows" rename to "stg_sama__pos_report_rows__dbt_backup";

-- created_at: 2026-11-30T08:54:53.397378500+00:00
-- finished_at: 2026-11-30T08:54:53.398718600+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows__dbt_tmp" rename to "stg_sama__pos_report_rows";

-- created_at: 2026-11-30T08:54:53.404591400+00:00
-- finished_at: 2026-11-30T08:54:53.406019300+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."stg_sama__pos_report_rows__dbt_backup" cascade
    ;

-- created_at: 2026-11-30T08:54:53.430111600+00:00
-- finished_at: 2026-11-30T08:54:53.433996100+00:00
-- elapsed: 3ms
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

-- created_at: 2026-11-30T08:54:53.429920200+00:00
-- finished_at: 2026-11-30T08:54:53.434006800+00:00
-- elapsed: 4ms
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

-- created_at: 2026-11-30T08:54:53.429705900+00:00
-- finished_at: 2026-11-30T08:54:53.437991700+00:00
-- elapsed: 8ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_stg_sama__pos_report_rows_pos_week_id.7a28f90c59
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_stg_sama__pos_report_rows_pos_week_id.7a28f90c59", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select pos_week_id
from "sama_pos"."main"."stg_sama__pos_report_rows"
where pos_week_id is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-11-30T08:54:53.435331300+00:00
-- finished_at: 2026-11-30T08:54:53.439459400+00:00
-- elapsed: 4ms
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

-- created_at: 2026-11-30T08:54:53.449287200+00:00
-- finished_at: 2026-11-30T08:54:53.452800100+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

  
  create view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" as (
    select
    *,
    dimension || '|' || name_key || '|' || cast(week_start as varchar) as pos_week_id
from "sama_pos"."main"."stg_sama__pos_report_rows"
qualify row_number() over (
    partition by dimension, name_key, week_start
    order by report_date desc
) = 1
  );
;

-- created_at: 2026-11-30T08:54:53.455008800+00:00
-- finished_at: 2026-11-30T08:54:53.456075100+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest" rename to "int_sama__pos_weekly_latest__dbt_backup";

-- created_at: 2026-11-30T08:54:53.459304400+00:00
-- finished_at: 2026-11-30T08:54:53.460524400+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" rename to "int_sama__pos_weekly_latest";

-- created_at: 2026-11-30T08:54:53.463349900+00:00
-- finished_at: 2026-11-30T08:54:53.464602400+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_backup" cascade
    ;

-- created_at: 2026-11-30T08:54:53.478803+00:00
-- finished_at: 2026-11-30T08:54:53.500054300+00:00
-- elapsed: 21ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.not_null_int_sama__pos_weekly_latest_pos_week_id.5e699cc324
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.not_null_int_sama__pos_weekly_latest_pos_week_id.5e699cc324", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select pos_week_id
from "sama_pos"."main"."int_sama__pos_weekly_latest"
where pos_week_id is null



  
  
      
    ) dbt_internal_test;

-- created_at: 2026-11-30T08:54:53.478803+00:00
-- finished_at: 2026-11-30T08:54:53.520854200+00:00
-- elapsed: 42ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.unique_int_sama__pos_weekly_latest_pos_week_id.f0c7adeda8
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.unique_int_sama__pos_weekly_latest_pos_week_id.f0c7adeda8", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    pos_week_id as unique_field,
    count(*) as n_records

from "sama_pos"."main"."int_sama__pos_weekly_latest"
where pos_week_id is not null
group by pos_week_id
having count(*) > 1



  
  
      
    ) dbt_internal_test;

