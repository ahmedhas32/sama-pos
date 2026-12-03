-- created_at: 2026-12-03T06:34:45.860324800+00:00
-- finished_at: 2026-12-03T06:34:45.880620600+00:00
-- elapsed: 20ms
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: dbt run query

  
  select min(week_start), max(week_start), count(distinct week_start) from "sama_pos"."raw"."sama_pdf_pos_all"
  
  limit 10
;

