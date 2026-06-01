
-- staging/stg_customers.sql
select
    customer_id,
    signup_date,
    country,
    customer_segment,
    case
        when customer_segment = 'Premium' then 'high'
        when customer_segment = 'Regular' then 'medium'
        else 'low'
    end as segment_tier
from {{ source('seeds', 'raw_customers') }}
