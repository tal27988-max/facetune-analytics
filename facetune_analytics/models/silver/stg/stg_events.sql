{{
    config(
        materialized='incremental',
        unique_key='event_id',
        incremental_strategy='merge'
    )
}}

WITH source_data AS (

    SELECT
        event_id,
        user_id,
        session_id,
        event_at,
        ingested_at,
        event_name,
        feature,
        edit_id,
        experiment_variant,
        ai_cost_usd,
        error_code,
        subscription_id

    FROM {{ source('bronze', 'raw_events') }}

    {% if is_incremental() %}

        WHERE ingested_at >= (
            SELECT DATEADD(
                day,
                -3,
                COALESCE(
                    MAX(ingested_at),
                    CAST('1900-01-01' AS TIMESTAMP_NTZ)
                )
            )
            FROM {{ this }}
        )

    {% endif %}

),

cleaned AS (

    SELECT
        NULLIF(TRIM(event_id), '') AS event_id,
        NULLIF(TRIM(user_id), '') AS user_id,
        NULLIF(TRIM(session_id), '') AS session_id,
        event_at,
        CAST(event_at AS DATE) AS event_date,
        ingested_at,
        NULLIF(LOWER(TRIM(event_name)), '') AS event_name,
        NULLIF(LOWER(TRIM(feature)), '') AS feature,
        NULLIF(TRIM(edit_id), '') AS edit_id,
        NULLIF(TRIM(experiment_variant), '') AS experiment_variant,
        ai_cost_usd,
        NULLIF(TRIM(error_code), '') AS error_code,
        NULLIF(TRIM(subscription_id), '') AS subscription_id

    FROM source_data

),

deduplicated AS (

    SELECT *
    FROM cleaned
    WHERE event_id IS NOT NULL

    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY event_id
        ORDER BY ingested_at DESC NULLS LAST
    ) = 1

),

final AS (

    SELECT d.*
    FROM deduplicated d

    {% if is_incremental() %}

        LEFT JOIN {{ this }} t
            ON d.event_id = t.event_id

        WHERE t.event_id IS NULL
            OR t.ingested_at IS NULL
            OR d.ingested_at >= t.ingested_at

    {% endif %}

)

SELECT *
FROM final