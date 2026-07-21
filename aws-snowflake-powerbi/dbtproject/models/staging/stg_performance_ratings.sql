WITH source AS (

    SELECT * FROM {{ source('raw', 'performance_ratings') }}

), renamed AS (

    SELECT
        performance_id::VARCHAR(6) AS performance_key,
        employee_id::VARCHAR(9) AS employee_key,
        TO_DATE(review_date, 'MM/DD/YYYY') AS review_date,
        environment_satisfaction::NUMBER(1, 0) AS environment_satisfaction_level,
        job_satisfaction::NUMBER(1, 0) AS job_satisfaction_level,
        relationship_satisfaction::NUMBER(1, 0) AS relationship_satisfaction_level,
        training_opportunities_within_year::NUMBER(1, 0) AS training_opportunities_within_year,
        training_opportunities_taken::NUMBER(1, 0) AS training_opportunities_taken,
        work_life_balance_satisfaction::NUMBER(1, 0) AS work_life_balance_satisfaction_level,
        self_rating::NUMBER(1, 0) AS self_rating_level,
        manager_rating::NUMBER(1, 0) AS manager_rating_level
    FROM
        source

)

SELECT
    performance_key,
    employee_key,
    review_date,
    environment_satisfaction_level,
    job_satisfaction_level,
    relationship_satisfaction_level,
    training_opportunities_within_year,
    training_opportunities_taken,
    work_life_balance_satisfaction_level,
    self_rating_level,
    manager_rating_level
FROM renamed