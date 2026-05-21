with source as (
    select * from {{ ref('raw_orders') }}
),

staged as (
    select
        order_id,
        customer_id,
        cast(order_date as date)    as order_date,
        lower(status)               as status,
        cast(amount as decimal(10,2)) as amount,
        month(cast(order_date as date)) as order_month,
        year(cast(order_date as date))  as order_year
    from source
)

select * from staged