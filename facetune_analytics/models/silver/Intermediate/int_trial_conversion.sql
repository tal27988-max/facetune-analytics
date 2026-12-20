WITH users AS (

    SELECT
        user_id,
        signup_at,
        country,
        platform,
        acquisition_channel

    FROM {{ ref('stg_users') }}

    WHERE signup_at < DATEADD(  day, 1, CAST('{{ var("data_as_of_date") }}' AS DATE)   )


),

first_subscription AS (

    SELECT
        subscription_id,
        user_id,
        plan,
        trial_started_at,
        cancelled_at

    FROM {{ ref('stg_subscriptions') }}

    WHERE trial_started_at < DATEADD(
        day, 1, CAST('{{ var("data_as_of_date") }}' AS DATE)
    )

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY user_id
        ORDER BY trial_started_at, subscription_id
    ) = 1

),

first_payment AS (

    SELECT
        subscription_id,
        user_id,
        MIN(paid_at) AS first_paid_at

    FROM {{ ref('stg_payments') }}

    WHERE payment_type = 'initial'
        AND amount_usd > 0
        AND paid_at < DATEADD(
            day, 1, CAST('{{ var("data_as_of_date") }}' AS DATE)
        )

    GROUP BY
        subscription_id,
        user_id

),

user_lifecycle AS (

    SELECT
        u.user_id,
        u.signup_at,

        CAST(DATE_TRUNC('month', u.signup_at) AS DATE)
            AS signup_cohort,

        u.country,
        u.platform,
        u.acquisition_channel,

        s.subscription_id,
        s.plan,
        s.trial_started_at,
        s.cancelled_at,

        DATEADD(
            day,
            {{ var('trial_duration_days') }},
            s.trial_started_at
        ) AS trial_end_at,

        p.first_paid_at

    FROM users AS u

    LEFT JOIN first_subscription AS s
        ON u.user_id = s.user_id

    LEFT JOIN first_payment AS p
        ON s.subscription_id = p.subscription_id
        AND s.user_id = p.user_id

),

conversion_window AS (

    SELECT
        *,

        DATEADD(
            day,
            {{ var('conversion_observation_days') }},
            trial_end_at
        ) AS conversion_deadline_at

    FROM user_lifecycle

),

final AS (

    SELECT
        *,

        DATEDIFF(
            day, signup_at, first_paid_at
        ) AS days_to_paid,

        CASE
            WHEN trial_started_at IS NOT NULL THEN 1
            ELSE 0
        END AS has_started_trial,

        CASE
            WHEN DATEADD(
                day,
                {{ var('conversion_observation_days') }},
                COALESCE(
                    trial_end_at,
                    DATEADD(
                        day,
                        {{ var('trial_duration_days') }},
                        signup_at
                    )
                )
            ) <= DATEADD(
                day, 1,
                CAST('{{ var("data_as_of_date") }}' AS DATE)
            )
            THEN 1
            ELSE 0
        END AS is_conversion_eligible,

        CASE
            WHEN first_paid_at >= trial_end_at
                AND first_paid_at < conversion_deadline_at
            THEN 1
            ELSE 0
        END AS is_converted

    FROM conversion_window

)

SELECT *
FROM final