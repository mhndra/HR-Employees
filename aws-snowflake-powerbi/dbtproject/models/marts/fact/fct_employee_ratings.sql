{{
    config(
        unique_key = 'rating_key'
    )
}}

WITH incremental AS (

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
    
    {% if is_incremental %}
    WHERE review_date > (SELECT MAX(review_date) FROM {{ this }})
    {% endif %}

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
    incremental