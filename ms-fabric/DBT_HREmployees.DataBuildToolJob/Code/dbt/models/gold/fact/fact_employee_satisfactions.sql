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
                '"Employee ID"',
                '"Environment Satisfaction Level"',
                '"Job Satisfaction Level"',
                '"Relationship Satisfaction Level"',
                '"Work Life Balance Satisfaction Level"'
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
        es."Employee Key" AS "Employee Key",
        ens."Satisfaction Level Key" AS "Environment Satisfaction Level Key",
        js."Satisfaction Level Key" AS "Job Satisfaction Level Key",
        rs."Satisfaction Level Key" AS "Relationship Satisfaction Level Key",
        ws."Satisfaction Level Key" AS "Work Life Balance Satisfaction Level Key"
    FROM
        keyed k
    LEFT JOIN (
        SELECT * FROM {{ ref('dim_employees_snapshot') }}
        WHERE dbt_valid_to IS NULL
    ) es
    ON
        k."Employee ID" = es."Employee ID"
    LEFT JOIN
        {{ ref('dim_satisfaction_levels') }} ens
    ON
        k."Environment Satisfaction Level" = ens."Satisfaction Level ID"
    LEFT JOIN
        {{ ref('dim_satisfaction_levels') }} js
    ON
        k."Job Satisfaction Level" = js."Satisfaction Level ID"
    LEFT JOIN
        {{ ref('dim_satisfaction_levels') }} rs
    ON
        k."Relationship Satisfaction Level" = rs."Satisfaction Level ID"
    LEFT JOIN
        {{ ref('dim_satisfaction_levels') }} ws
    ON
        k."Work Life Balance Satisfaction Level" = ws."Satisfaction Level ID"

), final AS (

    SELECT
        "Employee Satisfaction Key",
        "Employee Key",
        "Environment Satisfaction Level Key",
        "Job Satisfaction Level Key",
        "Relationship Satisfaction Level Key",
        "Work Life Balance Satisfaction Level Key",
        "Performance ID",
        "Review Date",
        "Loaded at (UTC)"
    FROM
        join_dimension_tables

)

SELECT * FROM final