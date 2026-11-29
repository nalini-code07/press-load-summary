-- Customer 3 has never placed a job, so both count
-- must be 0, not null.
-- No rows back means the test passes.
with expected as (
    select * from (values
        (1, 2, 200),
        (2, 3, 810),
        (3, 0, 0),
        (4, 1, 40)
    ) as t (customer_id, lifetime_jobs, lifetime_sheets)
),

actual as (
    select customer_id, lifetime_jobs, lifetime_sheets
    from {{ ref('dim_customers') }}
)

(select 'missing' as problem, * from expected except
select 'missing', * from actual)
union all
(select 'unexpected' as problem, * from actual except
select 'unexpected', * from expected)