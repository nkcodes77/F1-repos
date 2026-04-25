-- Staging model for Kaggle F1 races
with source as (
    select * from {{ source('kaggle', 'races') }}
),

renamed as (
    select
        raceid,
        year,
        round,
        circuitid,
        name,
        date,
        time,
        url
    from source
)

select * from renamed
