WITH source_data AS (

    SELECT
        subscription_id,
        user_id,
        plan,
        trial_started_at,
        paid_started_at,
        cancelled_at,
        status_as_of_nov30,
        price_usd

    FROM {{ source('bronze', 'raw_subscriptions') }}

),

cleaned AS (

    SELECT
        NULLIF(TRIM(subscription_id), '') AS subscription_id,
        NULLIF(TRIM(user_id), '') AS user_id,
        NULLIF(LOWER(TRIM(plan)), '') AS plan,
        trial_started_at,
        paid_started_at,
        cancelled_at,
        NULLIF( LOWER(TRIM(status_as_of_nov30)), '' ) AS status_as_of_nov30,
        price_usd

    FROM source_data

),

deduplicated AS (

    SELECT DISTINCT *
    FROM cleaned

)

SELECT *
FROM deduplicated