-- Staging model for OpenF1 weather data
with source as (
    select * from {{ source('openf1', 'f1_weather') }}
),

renamed as (
    select
        air_temperature,
        date,
        humidity,
        meeting_key,
        pressure,
        rainfall,
        session_key,
        track_temperature,
        wind_direction,
        wind_speed
    from source
)

select * from renamed
