{{
    config(
        unique_key = '"Employee Rating Key"'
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
                '"Self Rating Level"',
                '"Manager Rating Level"',
            ])
        }} AS "Employee Rating Key",
        "Performance ID",
        "Employee ID",
        "Review Date",
        "Training Opportunities within Year",
        "Training Opportunities Taken",
        "Self Rating Level",
        "Manager Rating Level",
        "Loaded at (UTC)"
    FROM
        performance_rating_renamed

), join_dimension_tables AS (

    SELECT
        k.*,
        es."Employee Key" AS "Employee Key",
        sr."Rating Level Key" AS "Self Rating Level Key",
        mr."Rating Level Key" AS "Manager Rating Level Key"
    FROM
        keyed k
    LEFT JOIN (
        SELECT * FROM {{ ref('dim_employees_snapshot') }}
        WHERE dbt_valid_to IS NULL
    ) es
    ON
        k."Employee ID" = es."Employee ID"
    LEFT JOIN
        {{ ref('dim_rating_levels') }} sr
    ON
        k."Self Rating Level" = sr."Rating Level ID"
    LEFT JOIN
        {{ ref('dim_rating_levels') }} mr
    ON
        k."Manager Rating Level" = mr."Rating Level ID"

), final AS (

    SELECT
        "Employee Rating Key",
        "Employee Key",
        "Self Rating Level Key",
        "Manager Rating Level Key",
        "Performance ID",
        "Review Date",
        "Training Opportunities within Year",
        "Training Opportunities Taken",
        "Loaded at (UTC)"
    FROM
        join_dimension_tables

)

SELECT * FROM final