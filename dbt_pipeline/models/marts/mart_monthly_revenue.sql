with orders as (
    select * from {{ ref('stg_orders') }}
),

monthly as (
    select
        order_year,
        order_month,
        count(order_id)                             as total_orders,
        sum(case when status = 'completed'
            then amount else 0 end)                 as total_revenue,
        sum(case when status = 'returned'
            then amount else 0 end)                 as returned_revenue,
        sum(case when status = 'cancelled'
            then amount else 0 end)                 as cancelled_revenue,
        count(case when status = 'completed'
            then 1 end)                             as completed_orders,
        count(case when status = 'returned'
            then 1 end)                             as returned_orders,
        count(case when status = 'cancelled'
            then 1 end)                             as cancelled_orders
    from orders
    group by order_year, order_month
    order by order_year, order_month
)

select * from monthly