SELECT
    subscription_id,
    user_id,
    plan,
    trial_started_at,
    paid_started_at,
    cancelled_at,
    first_payment_at,
    last_payment_at,
    status_as_of_nov30,
    price_usd,
    total_payments,
    total_revenue_usd,
    1 AS subscription_count,
    CASE WHEN total_payments > 0 THEN 1 ELSE 0 END AS has_paid,
    DATEDIFF('DAY', trial_started_at, paid_started_at ) AS days_to_paid

FROM {{ ref('int_paid_subscriptions') }}