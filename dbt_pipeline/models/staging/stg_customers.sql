with source as (
    select * from {{ ref('raw_customers') }}
),

staged as (
    select
        customer_id,
        first_name,
        last_name,
        first_name || ' ' || last_name as full_name,
        lower(email)                    as email,
        country
    from source
)

select * from staged