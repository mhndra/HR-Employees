WITH performances AS (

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
        is_attrition
    FROM
        {{ ref('int_performance_ratings_enriched') }}

)

SELECT * FROM performances