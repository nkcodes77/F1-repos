-- Mart: Race Lap Analysis - combines Kaggle and OpenF1 lap data
with kaggle_races as (
    select * from {{ ref('stg_kaggle_races') }}
),

kaggle_drivers as (
    select * from {{ ref('stg_kaggle_drivers') }}
),

kaggle_lap_times as (
    select * from {{ ref('stg_kaggle_lap_times') }}
),

openf1_laps as (
    select * from {{ ref('stg_openf1_laps') }}
),

openf1_sessions as (
    select * from {{ ref('stg_openf1_sessions') }}
),

-- Aggregate Kaggle lap stats per race and driver
kaggle_lap_stats as (
    select
        klt.raceid,
        klt.driverid,
        count(klt.lap) as total_laps,
        min(klt.milliseconds) as best_lap_ms,
        avg(klt.milliseconds) as avg_lap_ms
    from kaggle_lap_times klt
    group by klt.raceid, klt.driverid
),

-- Aggregate OpenF1 lap stats per session and driver
openf1_lap_stats as (
    select
        ol.session_key,
        ol.driver_number,
        count(ol.lap_number) as total_laps_openf1,
        min(ol.lap_duration) as best_lap_duration,
        avg(ol.lap_duration) as avg_lap_duration
    from openf1_laps ol
    where ol.lap_duration is not null
    group by ol.session_key, ol.driver_number
),

final as (
    select
        kr.raceid,
        kr.year,
        kr.name as race_name,
        kr.date as race_date,
        kd.driverid,
        kd.forename || ' ' || kd.surname as driver_name,
        kd.nationality as driver_nationality,
        kls.total_laps,
        kls.best_lap_ms,
        kls.avg_lap_ms,
        ols.session_key,
        ols.total_laps_openf1,
        ols.best_lap_duration,
        ols.avg_lap_duration
    from kaggle_races kr
    left join kaggle_lap_stats kls on kr.raceid = kls.raceid
    left join kaggle_drivers kd on kls.driverid = kd.driverid
    left join openf1_sessions os on kr.year = os.year and os.session_type = 'Race'
    left join openf1_lap_stats ols
        on os.session_key = ols.session_key
        and cast(kd.number as string) = cast(ols.driver_number as string)
)

select * from final
