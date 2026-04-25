-- Staging model for OpenF1 sessions
with source as (
    select * from {{ source('openf1', 'f1_sessions') }}
),

renamed as (
    select
        circuit_key,
        circuit_short_name,
        country_code,
        country_key,
        country_name,
        date_end,
        date_start,
        gmt_offset,
        location,
        meeting_key,
        meeting_name,
        meeting_official_name,
        session_key,
        session_name,
        session_type,
        year
    from source
)

select * from renamed
