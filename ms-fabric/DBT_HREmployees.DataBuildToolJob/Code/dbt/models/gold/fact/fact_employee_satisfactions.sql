{{
    config(
        unique_key = '"Employee Satisfaction Key"'
    )
}}

WITH performance_rating_renamed AS (

    SELECT * FROM {{ ref('performance_rating_renamed') }}

    {% if is_incremental() %}  
    WHERE "Loaded at (UTC)" > (SELECT MAX("Loaded at (UTC)") FROM {{ this }})
    {% endif %}

), keyed AS (

    SELECT
        {{ 
            dbt_utils.generate_surrogate_key([
                '"Performance ID"',
                '"Employee ID"'
            ])
        }} AS "Employee Satisfaction Key",
        "Performance ID",
        "Employee ID",
        "Review Date",
        "Environment Satisfaction Level",
        "Job Satisfaction Level",
        "Relationship Satisfaction Level",
        "Work Life Balance Satisfaction Level",
        "Loaded at (UTC)"
    FROM
        performance_rating_renamed

), join_dimension_tables AS (

    SELECT
        k.*,
        es."Employee Key" AS "Employee Key"
    FROM
        keyed k
    LEFT JOIN (
        SELECT * FROM {{ ref('dim_employees_snapshot') }}
        WHERE dbt_valid_to IS NULL
    ) es
    ON
        k."Employee ID" = es."Employee ID"

), final AS (

    SELECT
        "Employee Satisfaction Key",
        "Employee Key",
        "Performance ID",
        "Employee ID",
        "Review Date",
        "Environment Satisfaction Level",
        "Job Satisfaction Level",
        "Relationship Satisfaction Level",
        "Work Life Balance Satisfaction Level",
        "Loaded at (UTC)"
    FROM
        join_dimension_tables

)

SELECT * FROM final