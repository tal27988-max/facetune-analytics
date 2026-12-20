select
    sum(trial_count) as total_trials,
    sum(eligible_trial_count) as eligible_trials,
    sum(converted_count) as converted_users,

    round(
        100.0 * sum(converted_count)
        / nullif(sum(eligible_trial_count), 0),
        2
    ) as conversion_rate_pct

from {{ ref('fct_trial_conversion') }}