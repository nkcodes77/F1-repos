-- Staging model for OpenF1 race results (driver info)
with source as (
    select * from {{ source('openf1', 'f1_results') }}
),

renamed as (
    select
        broadcast_name,
        country_code,
        country_key,
        country_name,
        driver_number,
        first_name,
        full_name,
        headshot_url,
        last_name,
        meeting_key,
        name_acronym,
        session_key,
        team_colour,
        team_name
    from source
)

select * from renamed
