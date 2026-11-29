-- Returns a row for every customer whose totals are
-- No rows back means the test passes.
with expected as (
    select * from (values
        (1, 2, 200),
        (2, 3, 810),
        (4, 1, 40)
    ) as t(customer_id, num_jobs, total_sheets)
),

actual as (
    select customer_id, num_jobs, total_sheets
    from {{ ref('press_jobs_summary') }}
)

(select 'missing' as problem, * from expected except
select 'missing', * from actual)
union all
(select 'unexpected' as problem, * from actual except
select 'unexpected', * from expected) 