with source as (

    select * from {{ source('sama', 'sama_pdf_pos_all') }}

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