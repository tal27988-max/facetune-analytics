WITH subscriptions AS (

    SELECT *
    FROM {{ ref('stg_subscriptions') }}
    WHERE paid_started_at IS NOT NULL

),

payments AS (

    SELECT
        subscription_id,
        MIN(paid_at) AS first_payment_at,
        MAX(paid_at) AS last_payment_at,
        COUNT(*) AS total_payments,
        SUM(amount_usd) AS total_revenue_usd
    FROM {{ ref('stg_payments') }}
    GROUP BY subscription_id

)

SELECT
    s.subscription_id,
    s.user_id,
    s.plan,
    s.trial_started_at,
    s.paid_started_at,
    s.cancelled_at,
    s.status_as_of_nov30,
    s.price_usd,
    p.first_payment_at,
    p.last_payment_at,
    COALESCE(p.total_payments, 0) AS total_payments,
    COALESCE(p.total_revenue_usd, 0) AS total_revenue_usd

FROM subscriptions AS s

LEFT JOIN payments AS p
    ON s.subscription_id = p.subscription_id