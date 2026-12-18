{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}


select distinct city_code, city_en, city_ar, region_code, region_en, region_ar
from {{ ref('city_region') }}