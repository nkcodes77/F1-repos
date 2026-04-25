-- Staging model for OpenF1 car data (telemetry)
with source as (
    select * from {{ source('openf1', 'f1_car_data') }}
),

renamed as (
    select
        brake,
        date,
        driver_number,
        drs,
        meeting_key,
        n_gear,
        rpm,
        session_key,
        speed,
        throttle
    from source
)

select * from renamed
