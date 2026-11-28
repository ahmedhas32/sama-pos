-- created_at: 2026-11-28T10:30:59.084258200+00:00
-- finished_at: 2026-11-28T10:30:59.084934400+00:00
-- elapsed: 676us
-- outcome: success
-- dialect: duckdb
-- node_id: not available
-- query_id: not available
-- desc: dbt run query

  
  select 'kapsarc_pos' as t, count(*) as n from raw.kapsarc_pos union all select 'sama_pdf_pos', count(*) from raw.sama_pdf_pos union all select 'sama_pdf_pos_all', count(*) from raw.sama_pdf_pos_all
  
  limit 10
;

