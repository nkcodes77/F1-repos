-- Staging model for Kaggle F1 lap times
with source as (
    select * from {{ source('kaggle', 'lap_times') }}
),

renamed as (
    select
        raceid,
        driverid,
        lap,
        position,
        time,
        milliseconds
    from source
)

select * from renamed
