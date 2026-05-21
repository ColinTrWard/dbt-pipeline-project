with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

joined as (
    select
        c.customer_id,
        c.full_name,
        c.email,
        c.country,
        count(o.order_id)                           as total_orders,
        sum(case when o.status = 'completed'
            then o.amount else 0 end)               as total_revenue,
        avg(case when o.status = 'completed'
            then o.amount else 0 end)               as avg_order_value,
        min(o.order_date)                           as first_order_date,
        max(o.order_date)                           as last_order_date,
        sum(case when o.status = 'returned'
            then 1 else 0 end)                      as total_returns
    from customers c
    left join orders o on c.customer_id = o.customer_id
    group by c.customer_id, c.full_name, c.email, c.country
)

select * from joined