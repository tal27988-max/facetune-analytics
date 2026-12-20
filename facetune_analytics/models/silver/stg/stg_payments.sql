WITH source_data AS (

    SELECT
        payment_id,
        subscription_id,
        user_id,
        paid_at,
        amount_usd,
        currency,
        payment_type

    FROM {{ source('bronze', 'raw_payments') }}

),

cleaned AS (

    SELECT
        NULLIF(TRIM(payment_id), '') AS payment_id,
        NULLIF(TRIM(subscription_id), '') AS subscription_id,
        NULLIF(TRIM(user_id), '') AS user_id,
        paid_at,
        CAST(paid_at AS DATE) AS paid_date,
        amount_usd,
        NULLIF(UPPER(TRIM(currency)), '') AS currency,
        NULLIF(LOWER(TRIM(payment_type)), '') AS payment_type
    FROM source_data

),

deduplicated AS (

    SELECT DISTINCT *
    FROM cleaned

)

SELECT *
FROM deduplicated