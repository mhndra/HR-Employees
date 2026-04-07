WITH performances AS (

    SELECT
        performance_key AS rating_key,
        employee_key,
        review_date,
        training_opportunities_within_year,
        training_opportunities_taken,
        self_rating_level,
        manager_rating_level
    FROM
        {{ ref('stg_performance_ratings') }}

)

SELECT
    rating_key,
    employee_key,
    review_date,
    training_opportunities_within_year,
    training_opportunities_taken,
    self_rating_level,
    manager_rating_level
FROM 
    performances