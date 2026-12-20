SELECT
    user_id,
    days_to_paid,
    has_started_trial,
    is_conversion_eligible,
    is_converted,

    CASE WHEN has_started_trial = 1 THEN 1 ELSE 0 END                                                       AS trial_count,
    CASE WHEN has_started_trial = 1 AND is_conversion_eligible = 1 THEN 1 ELSE 0 END                        AS eligible_trial_count,
    CASE WHEN has_started_trial = 1 AND is_conversion_eligible = 1 AND is_converted = 1 THEN 1 ELSE 0 END   AS converted_count

FROM {{ ref('int_trial_conversion') }}