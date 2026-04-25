-- Mart: Pit Stop Comparison - combines Kaggle and OpenF1 pit stop data
with kaggle_pit as (
    select * from {{ ref('stg_kaggle_pit_stops') }}
),

kaggle_drivers as (
    select * from {{ ref('stg_kaggle_drivers') }}
),

kaggle_races as (
    select * from {{ ref('stg_kaggle_races') }}
),

openf1_pit as (
    select * from {{ ref('stg_openf1_pit') }}
),

openf1_sessions as (
    select * from {{ ref('stg_openf1_sessions') }}
),

openf1_weather as (
    select * from {{ ref('stg_openf1_weather') }}
),

-- Kaggle pit stops with driver and race info
kaggle_pit_enriched as (
    select
        kp.raceid,
        kr.year,
        kr.name as race_name,
        kd.forename || ' ' || kd.surname as driver_name,
        kd.number as driver_number,
        kp.stop as stop_number,
        kp.lap as pit_lap,
        kp.duration as pit_duration_str,
        kp.milliseconds as pit_duration_ms
    from kaggle_pit kp
    left join kaggle_drivers kd on kp.driverid = kd.driverid
    left join kaggle_races kr on kp.raceid = kr.raceid
),

-- OpenF1 pit stops with session info
openf1_pit_enriched as (
    select
        op.session_key,
        os.year,
        os.meeting_name,
        op.driver_number,
        op.lap_number as pit_lap,
        op.pit_duration as pit_duration_sec,
        ow.air_temperature,
        ow.track_temperature,
        ow.rainfall
    from openf1_pit op
    left join openf1_sessions os on op.session_key = os.session_key
    left join openf1_weather ow
        on op.session_key = ow.session_key
        and abs(timestamp_diff(op.date, ow.date, second)) < 60
)

select
    kpe.year,
    kpe.race_name,
    kpe.driver_name,
    kpe.driver_number,
    kpe.stop_number,
    kpe.pit_lap,
    kpe.pit_duration_ms / 1000.0 as kaggle_pit_duration_sec,
    ope.pit_duration_sec as openf1_pit_duration_sec,
    ope.air_temperature,
    ope.track_temperature,
    ope.rainfall
from kaggle_pit_enriched kpe
left join openf1_pit_enriched ope
    on kpe.year = ope.year
    and cast(kpe.driver_number as string) = cast(ope.driver_number as string)
    and kpe.pit_lap = ope.pit_lap
