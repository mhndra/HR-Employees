WITH performance_ratings AS (

    SELECT * FROM {{ ref('stg_performance_ratings') }}

), employees AS (

    SELECT * FROM {{ ref('stg_employees') }}

), performance_enriched AS (

    SELECT
        per.performance_key,
        per.employee_key,
        per.review_date,
        per.environment_satisfaction_level,
        per.job_satisfaction_level,
        per.relationship_satisfaction_level,
        per.training_opportunities_within_year,
        per.training_opportunities_taken,
        per.work_life_balance_satisfaction_level,
        per.self_rating_level,
        per.manager_rating_level,
        emp.years_at_company,
        emp.years_in_most_recent_role,
        emp.years_since_last_promotion,
        emp.years_with_current_manager,
        emp.is_attrition
    FROM
        performance_ratings AS per
    JOIN
        employees AS emp
    ON
        per.employee_key = emp.employee_key

)

SELECT
    performance_key,
    employee_key,
    review_date,
    years_at_company,
    years_in_most_recent_role,
    years_since_last_promotion,
    years_with_current_manager,
    training_opportunities_within_year,
    training_opportunities_taken,
    self_rating_level,
    manager_rating_level,
    environment_satisfaction_level,
    job_satisfaction_level,
    relationship_satisfaction_level,
    work_life_balance_satisfaction_level,
    is_attrition
FROM
    performance_enriched