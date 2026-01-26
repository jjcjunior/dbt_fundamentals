
With orders as (

    select *
    from {{ref('stg_jaffle_shop__orders')}}

),


payments as (
    
    
    Select *
    from {{ref('stg_stripe__payments')}} 
    ),


orders_payments as (
    SELECT order_id, 
    sum(case when status = 'success' then amount end) as amount
    from payments 
    group by 1
),

final as (

    select
        o.order_id,
        o.customer_id,
        o.order_date,
        coalesce (op.amount, 0) as amount

    from orders as o
    left join orders_payments op using (order_id)
)

select * from final
