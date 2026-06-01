
-- marts/dim_customers.sql
with customers as (
    select * from {{ ref('stg_customers') }}
),

transactions as (
    select
        customer_id,
        count(*) as total_transactions,
        sum(amount) as total_spent,
        avg(amount) as avg_transaction_value,
        max(transaction_date) as last_transaction_date
    from {{ ref('stg_transactions') }}
    group by 1
)

select
    c.customer_id,
    c.signup_date,
    c.country,
    c.customer_segment,
    c.segment_tier,
    coalesce(t.total_transactions, 0) as total_transactions,
    coalesce(t.total_spent, 0) as total_spent,
    coalesce(t.avg_transaction_value, 0) as avg_transaction_value,
    t.last_transaction_date,
    case
        when coalesce(t.total_spent, 0) > 5000 then 'High Value'
        when coalesce(t.total_spent, 0) > 1000 then 'Medium Value'
        else 'Low Value'
    end as customer_value_tier
from customers c
left join transactions t on c.customer_id = t.customer_id
