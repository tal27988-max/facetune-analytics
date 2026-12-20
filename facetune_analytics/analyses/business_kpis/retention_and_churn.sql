select
    month_date,

    sum(is_active_start) as active_users_start,
    sum(is_active_end) as active_users_end,
    sum(is_retained) as retained_users,
    sum(is_churned) as churned_users,

    round(
        100.0 * sum(is_retained)
        / nullif(sum(is_active_start), 0),
        2
    ) as retention_rate_pct,

    round(
        100.0 * sum(is_churned)
        / nullif(sum(is_active_start), 0),
        2
    ) as churn_rate_pct

from {{ ref('fct_monthly_paid_users') }}

group by
    month_date

order by
    month_date