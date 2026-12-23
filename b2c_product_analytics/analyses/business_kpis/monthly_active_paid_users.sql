select
    month_date,
    sum(is_active_during_month) as monthly_active_paid_users

from {{ ref('fct_monthly_paid_users') }}

group by
    month_date

order by
    month_date