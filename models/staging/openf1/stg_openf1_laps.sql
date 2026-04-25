-- Staging model for OpenF1 laps
with source as (
    select * from {{ source('openf1', 'f1_laps') }}
),

renamed as (
    select
        date_start,
        driver_number,
        duration_sector_1,
        duration_sector_2,
        duration_sector_3,
        i2_tire_stint,
        is_pit_out_lap,
        lap_duration,
        lap_number,
        meeting_key,
        segments_sector_1,
        segments_sector_2,
        segments_sector_3,
        session_key,
        st_speed
    from source
)

select * from renamed
