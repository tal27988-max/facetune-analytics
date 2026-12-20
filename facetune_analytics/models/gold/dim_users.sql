SELECT
    user_id,
    signup_date,
    YEAR(signup_date) AS signup_year,
    MONTH(signup_date) AS signup_month,
    DATE_TRUNC('MONTH', signup_date)::DATE AS signup_cohort,
    country,
    platform,
    acquisition_channel

FROM {{ ref('stg_users') }}