WITH source_data AS (

    SELECT
        user_id,
        signup_at,
        country,
        platform,
        acquisition_channel
    FROM {{ source('bronze', 'raw_users') }}

),

cleaned AS (

    SELECT
        NULLIF(TRIM(user_id), '') AS user_id,
        signup_at,
        CAST(signup_at AS DATE) AS signup_date,

        COALESCE(
            NULLIF(UPPER(TRIM(country)), ''),
            'UNKNOWN'
        ) AS country,

        COALESCE(
            NULLIF(LOWER(TRIM(platform)), ''),
            'unknown'
        ) AS platform,

        COALESCE(
            NULLIF(LOWER(TRIM(acquisition_channel)), ''),
            'unknown'
        ) AS acquisition_channel

    FROM source_data

),

deduplicated AS (

    SELECT DISTINCT *
    FROM cleaned

)

SELECT *
FROM deduplicated