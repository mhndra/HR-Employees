WITH satisfactions AS (

    SELECT
        performance_key AS satisfaction_key,
        employee_key,
        review_date,
        environment_satisfaction_level,
        job_satisfaction_level,
        relationship_satisfaction_level,
        work_life_balance_satisfaction_level
    FROM
        {{ ref('int_performance_ratings_enriched') }}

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
    satisfactions