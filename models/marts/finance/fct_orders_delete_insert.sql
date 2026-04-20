{{
    config(
        materialized='incremental',
        unique_key='order_date',
        incremental_strategy='delete+insert'
    )
}}

with orders as (
    select * from {{ ref('stg_jaffle_shop__orders') }}
),

payments as (
    select * from {{ ref('stg_stripe__payments') }}
),

order_payments as (
    select
        order_id,
        min(created_at) as created_at,
        sum(case when status = 'success' then payment_amount end) as order_amount
    from payments
    group by 1
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        orders.order_date,
        coalesce(order_payments.order_amount, 0) as order_amount,
        order_payments.created_at
    from orders
    left join order_payments using (order_id)
)

select * from final

{%- if is_incremental() %}
    where order_date > (select max(order_date) from {{ this }})
{%- endif %}
