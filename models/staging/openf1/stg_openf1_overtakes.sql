-- Staging model for OpenF1 overtakes
with source as (
    select * from {{ source('openf1', 'f1_overtakes') }}
),

renamed as (
    select
        driver_number,
        lap,
        meeting_key,
        overtaken_driver,
        session_key
    from source
)

select * from renamed
