{{ config(
    materialized = 'table',
    post_hook = "copy (select * from {{ this }}) to 'exports/{{ this.name }}.parquet' (format parquet)"
) }}


with m as (
    select distinct code, name_en_std, name_ar_std, parent_code
    from {{ ref('name_mapping') }}
    where code <> 'TOTAL'
)

select m.code                                  as activity_code,
       m.name_en_std                           as activity_en,
       m.name_ar_std                           as activity_ar,
       m.parent_code,
       coalesce(m.parent_code, m.code)         as group_code,

       coalesce(m2.name_en_std, m.name_en_std) as group_en,
       coalesce(m2.name_ar_std, m.name_ar_std) as group_ar
from m
left join m as m2 on m.parent_code = m2.code /*الفكرة هنا ان فيه حاجة و هي ال transport دي كانت مجملة فيما قبل 2025 و اتفصلت بعد كدا 
فبقول له شوف لو ليه parent code يبقا خليه في group_en 
و الله لو ملوشش يبقا فعلا الكود نفسه هو ال parent وهو ما قبل 2025*/