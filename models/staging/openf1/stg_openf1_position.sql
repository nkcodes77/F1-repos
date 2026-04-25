-- Staging model for OpenF1 driver positions
with source as (
    select * from {{ source('openf1', 'f1_position') }}
),

renamed as (
    select
        date,
        driver_number,
        meeting_key,
        position,
        session_key
    from source
)

select * from renamed
