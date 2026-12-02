-- created_at: 2026-12-02T07:38:24.701543+00:00
-- finished_at: 2026-12-02T07:38:24.715117700+00:00
-- elapsed: 13ms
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

-- created_at: 2026-12-02T07:38:24.730985500+00:00
-- finished_at: 2026-12-02T07:38:24.732547600+00:00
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

-- created_at: 2026-12-02T07:38:24.735184600+00:00
-- finished_at: 2026-12-02T07:38:24.738358900+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "connection_name": "", "dbt_version": "2.0.0", "profile_name": "sama_pos", "target_name": "dev"} */

    
    
        create schema if not exists "sama_pos"."main"
    ;

-- created_at: 2026-12-02T07:38:24.839318400+00:00
-- finished_at: 2026-12-02T07:38:24.854947700+00:00
-- elapsed: 15ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: get_relation > list_relations call
SELECT table_catalog, table_schema, table_name, table_type FROM information_schema.tables WHERE table_schema = 'main' AND lower(table_catalog) = lower('sama_pos');

-- created_at: 2026-12-02T07:38:24.869448600+00:00
-- finished_at: 2026-12-02T07:38:24.874390200+00:00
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

-- created_at: 2026-12-02T07:38:24.881255200+00:00
-- finished_at: 2026-12-02T07:38:24.885726800+00:00
-- elapsed: 4ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows" rename to "stg_sama__pos_report_rows__dbt_backup";

-- created_at: 2026-12-02T07:38:24.888147300+00:00
-- finished_at: 2026-12-02T07:38:24.889364500+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."stg_sama__pos_report_rows__dbt_tmp" rename to "stg_sama__pos_report_rows";

-- created_at: 2026-12-02T07:38:24.895151600+00:00
-- finished_at: 2026-12-02T07:38:24.897948900+00:00
-- elapsed: 2ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.stg_sama__pos_report_rows
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.stg_sama__pos_report_rows", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."stg_sama__pos_report_rows__dbt_backup" cascade
    ;

-- created_at: 2026-12-02T07:38:24.946803700+00:00
-- finished_at: 2026-12-02T07:38:24.953458700+00:00
-- elapsed: 6ms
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

-- created_at: 2026-12-02T07:38:24.947201300+00:00
-- finished_at: 2026-12-02T07:38:24.953680900+00:00
-- elapsed: 6ms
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

-- created_at: 2026-12-02T07:38:24.948031700+00:00
-- finished_at: 2026-12-02T07:38:24.955269100+00:00
-- elapsed: 7ms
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

-- created_at: 2026-12-02T07:38:24.948505800+00:00
-- finished_at: 2026-12-02T07:38:24.968618400+00:00
-- elapsed: 20ms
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

-- created_at: 2026-12-02T07:38:24.967931200+00:00
-- finished_at: 2026-12-02T07:38:24.998908100+00:00
-- elapsed: 30ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.unique_tests_raw
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.unique_tests_raw", "profile_name": "sama_pos", "target_name": "dev"} */

    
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

-- created_at: 2026-12-02T07:38:25.009305200+00:00
-- finished_at: 2026-12-02T07:38:25.012447600+00:00
-- elapsed: 3ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos._stg__draft
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos._stg__draft", "profile_name": "sama_pos", "target_name": "dev"} */

  
  create view "sama_pos"."main"."_stg__draft__dbt_tmp" as (
    select name_key, min(week_start) as first_week, max(week_start) as last_week, count(*) as n
from "sama_pos"."main"."stg_sama__pos_report_rows"
where dimension = 'activity'
group by 1
order by 2, 1
  );
;

-- created_at: 2026-12-02T07:38:25.008631800+00:00
-- finished_at: 2026-12-02T07:38:25.015187600+00:00
-- elapsed: 6ms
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

-- created_at: 2026-12-02T07:38:25.014868400+00:00
-- finished_at: 2026-12-02T07:38:25.016265900+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos._stg__draft
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos._stg__draft", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."_stg__draft__dbt_tmp" rename to "_stg__draft";

-- created_at: 2026-12-02T07:38:25.018234+00:00
-- finished_at: 2026-12-02T07:38:25.019827800+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest" rename to "int_sama__pos_weekly_latest__dbt_backup";

-- created_at: 2026-12-02T07:38:25.020041100+00:00
-- finished_at: 2026-12-02T07:38:25.020472300+00:00
-- elapsed: 431us
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos._stg__draft
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos._stg__draft", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."_stg__draft__dbt_backup" cascade
    ;

-- created_at: 2026-12-02T07:38:25.022143100+00:00
-- finished_at: 2026-12-02T07:38:25.023717700+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */
alter view "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_tmp" rename to "int_sama__pos_weekly_latest";

-- created_at: 2026-12-02T07:38:25.029227+00:00
-- finished_at: 2026-12-02T07:38:25.030657900+00:00
-- elapsed: 1ms
-- outcome: success
-- dialect: duckdb
-- node_id: model.sama_pos.int_sama__pos_weekly_latest
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "model.sama_pos.int_sama__pos_weekly_latest", "profile_name": "sama_pos", "target_name": "dev"} */

      drop view if exists "sama_pos"."main"."int_sama__pos_weekly_latest__dbt_backup" cascade
    ;

-- created_at: 2026-12-02T07:38:25.047268100+00:00
-- finished_at: 2026-12-02T07:38:25.085650500+00:00
-- elapsed: 38ms
-- outcome: success
-- dialect: duckdb
-- node_id: test.sama_pos.unique_record
-- query_id: not available
-- desc: execute adapter call
/* {"app": "dbt", "dbt_version": "2.0.0", "node_id": "test.sama_pos.unique_record", "profile_name": "sama_pos", "target_name": "dev"} */

    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  with first_vs_latest as (
    select dimension, name_key, week_start,
           arg_min(value_k_sar, report_date) as value_first,
           arg_max(value_k_sar, report_date) as value_latest
    from "sama_pos"."main"."int_sama__pos_weekly_latest"
    group by all
)
select * from first_vs_latest where value_first <> value_latest
  
  
      
    ) dbt_internal_test;

-- created_at: 2026-12-02T07:38:25.051074300+00:00
-- finished_at: 2026-12-02T07:38:25.111039900+00:00
-- elapsed: 59ms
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

-- created_at: 2026-12-02T07:38:25.047964+00:00
-- finished_at: 2026-12-02T07:38:25.126693800+00:00
-- elapsed: 78ms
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

