with source as (

    select * from {{ source('sama', 'sama_pdf_pos_all') }}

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