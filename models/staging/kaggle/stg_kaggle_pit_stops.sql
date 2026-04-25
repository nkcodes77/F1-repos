-- Staging model for Kaggle F1 pit stops
with source as (
    select * from {{ source('kaggle', 'pit_stops_k') }}
),

renamed as (
    select
        raceid,
        driverid,
        stop,
        lap,
        time,
        duration,
        milliseconds
    from source
)

select * from renamed
