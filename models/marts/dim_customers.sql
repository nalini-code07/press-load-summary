select
    customer_id,
    shop_name,
    contact_name,
    email,
    joined_at,
    coalesce(num_jobs, 0) as lifetime_jobs,
    coalesce(total_sheets, 0) as lifetime_sheets
from {{ ref('stg_customers') }}
left join {{ ref('press_jobs_summary') }} using
(customer_id) 
