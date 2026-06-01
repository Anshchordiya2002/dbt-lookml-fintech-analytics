
-- staging/stg_transactions.sql
select
    transaction_id,
    customer_id,
    transaction_date,
    amount,
    currency,
    transaction_type,
    date(transaction_date) as transaction_date_only,
    strftime(transaction_date, '%Y') as transaction_year,
    strftime(transaction_date, '%m') as transaction_month
from {{ source('seeds', 'raw_transactions') }}
where amount > 0
