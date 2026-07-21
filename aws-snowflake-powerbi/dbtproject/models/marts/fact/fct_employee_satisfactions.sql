{{
    config(
        unique_key = 'satisfaction_key'
    )
}}

WITH incremental AS (

    SELECT
        performance_key AS satisfaction_key,
        employee_key,
        review_date,
        environment_satisfaction_level,
        job_satisfaction_level,
        relationship_satisfaction_level,
        work_life_balance_satisfaction_level
    FROM
        {{ ref('stg_performance_ratings') }}
    
    {% if is_incremental %}
    WHERE review_date > (SELECT MAX(review_date) FROM {{ this }})
    {% endif %}

)

SELECT
    satisfaction_key,
    employee_key,
    review_date,
    environment_satisfaction_level,
    job_satisfaction_level,
    relationship_satisfaction_level,
    work_life_balance_satisfaction_level
FROM 
    incremental