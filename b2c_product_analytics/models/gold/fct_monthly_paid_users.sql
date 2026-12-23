WITH payments AS (

    SELECT
        p.user_id,
        p.paid_at AS period_start,

        CASE
            WHEN s.plan = 'monthly'
                THEN DATEADD('MONTH', 1, p.paid_at)
            WHEN s.plan = 'annual'
                THEN DATEADD('YEAR', 1, p.paid_at)
        END AS period_end

    FROM {{ ref('stg_payments') }} AS p

    INNER JOIN {{ ref('int_paid_subscriptions') }} AS s
        ON p.subscription_id = s.subscription_id
        AND p.user_id = s.user_id

),

months AS (

    SELECT
        DATEADD(
            'MONTH',
            ROW_NUMBER() OVER (ORDER BY SEQ4()) - 1,
            '2026-09-01'::DATE
        ) AS month_date

    FROM TABLE(GENERATOR(ROWCOUNT => 3))

),

user_monthly_status AS (

    SELECT
        p.user_id,
        m.month_date,

        MAX(CASE
            WHEN p.period_start <= m.month_date
                AND p.period_end > m.month_date
            THEN 1 ELSE 0
        END) AS is_active_start,

        MAX(CASE
            WHEN p.period_start < DATEADD('MONTH', 1, m.month_date)
                AND p.period_end >= DATEADD('MONTH', 1, m.month_date)
            THEN 1 ELSE 0
        END) AS is_active_end

    FROM payments AS p

    INNER JOIN months AS m
        ON p.period_start < DATEADD('MONTH', 1, m.month_date)
        AND p.period_end > m.month_date

    GROUP BY
        p.user_id,
        m.month_date

)

SELECT
    user_id,
    month_date,
    1 AS is_active_during_month,
    is_active_start,
    is_active_end,

    CASE
        WHEN is_active_start = 1 AND is_active_end = 1
        THEN 1 ELSE 0
    END AS is_retained,

    CASE
        WHEN is_active_start = 1 AND is_active_end = 0
        THEN 1 ELSE 0
    END AS is_churned

FROM user_monthly_status