SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT session_id) AS unique_sessions,
    COUNT_IF(started_at IS NULL) AS invalid_start_dates,
    COUNT_IF(ended_at IS NULL) AS invalid_end_dates
FROM FACETUNE_DB.SILVER.STG_SESSIONS;


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT event_id) AS unique_events,
    COUNT_IF(event_id IS NULL) AS null_event_ids,
    COUNT(event_id) - COUNT(DISTINCT event_id)
        AS duplicate_records
FROM FACETUNE_DB.RAW.RAW_EVENTS;




DESC TABLE RAW.RAW_USERS;

DESC TABLE RAW.RAW_SUBSCRIPTIONS;

DESC TABLE RAW.RAW_PAYMENTS;

DESC TABLE RAW.RAW_EVENTS;

SELECT *
FROM RAW.RAW_SESSIONS
LIMIT 10;

SELECT
    'payment_type' AS field_name,
    payment_type AS field_value,
    COUNT(*) AS row_count
FROM SILVER.STG_PAYMENTS
GROUP BY payment_type

UNION ALL

SELECT
    'plan',
    plan,
    COUNT(*)
FROM SILVER.STG_SUBSCRIPTIONS
GROUP BY plan

UNION ALL

SELECT
    'subscription_status',
    status_as_of_nov30,
    COUNT(*)
FROM SILVER.STG_SUBSCRIPTIONS
GROUP BY status_as_of_nov30

ORDER BY field_name, field_value;