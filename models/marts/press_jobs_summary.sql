select
    customer_id,
    count(job_id) as num_jobs,
    sum(paper_sheets) as total_sheets
from {{ ref('stg_jobs') }}
group by customer_id