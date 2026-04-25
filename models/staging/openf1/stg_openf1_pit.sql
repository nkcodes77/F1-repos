-- Staging model for OpenF1 pit stops
with source as (
    select * from {{ source('openf1', 'f1_pit') }}
),

renamed as (
    select
        date,
        driver_number,
        lap_number,
        meeting_key,
        pit_duration,
        session_key
    from source
)

select * from renamed
