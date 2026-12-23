WITH source_data AS (

    SELECT
        C1 AS session_id,
        C2 AS user_id,
        C3 AS started_at,
        C4 AS ended_at

    FROM {{ source('bronze', 'raw_sessions') }}

),

cleaned AS (

    SELECT
        NULLIF(TRIM(session_id), '') AS session_id,
        NULLIF(TRIM(user_id), '') AS user_id,

        TRY_CAST(started_at AS TIMESTAMP_NTZ) AS started_at,
        TRY_CAST(ended_at AS TIMESTAMP_NTZ) AS ended_at

    FROM source_data

    WHERE NOT (
        COALESCE(LOWER(TRIM(session_id)), '') = 'session_id'
        AND COALESCE(LOWER(TRIM(user_id)), '') = 'user_id'
        AND COALESCE(LOWER(TRIM(started_at)), '') = 'started_at'
        AND COALESCE(LOWER(TRIM(ended_at)), '') = 'ended_at'
    )

),

deduplicated AS (

    SELECT DISTINCT *
    FROM cleaned

)

SELECT
    session_id,
    user_id,
    started_at,
    ended_at,
    DATEDIFF('second', started_at, ended_at)
        AS session_duration_seconds

FROM deduplicated