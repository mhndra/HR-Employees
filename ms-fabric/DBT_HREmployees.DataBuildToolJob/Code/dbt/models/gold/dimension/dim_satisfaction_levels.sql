{{ 
    config(
        materialized='table'
    )
}}

WITH satisfied_level_renamed AS (

    SELECT * FROM {{ ref('satisfied_level_renamed') }}
    
), distinction AS (

    SELECT DISTINCT
        "Satisfaction Level ID",
        "Satisfaction Level Name",
        "Loaded at (UTC)"
    FROM
        satisfied_level_renamed

), keyed AS (

    SELECT
        {{
            dbt_utils.generate_surrogate_key([
                '"Satisfaction Level ID"'
            ])
        }} AS "Satisfaction Level Key",
        "Satisfaction Level ID",
        "Satisfaction Level Name",
        "Loaded at (UTC)"
    FROM
        distinction

), final AS (

    SELECT
        "Satisfaction Level Key",
        "Satisfaction Level ID",
        "Satisfaction Level Name",
        "Loaded at (UTC)"
    FROM
        keyed

)

SELECT * FROM final