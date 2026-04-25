-- Staging model for Kaggle F1 drivers
with source as (
    select * from {{ source('kaggle', 'drivers') }}
),

renamed as (
    select
        driverid,
        driverref,
        number,
        code,
        forename,
        surname,
        dob,
        nationality,
        url
    from source
)

select * from renamed
