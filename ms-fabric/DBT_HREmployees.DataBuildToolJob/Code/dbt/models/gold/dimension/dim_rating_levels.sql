{{ 
    config(
        materialized='table'
    )
}}

WITH rating_level_renamed AS (

    SELECT * FROM {{ ref('rating_level_renamed') }}

), distinction AS (

    SELECT DISTINCT
        "Rating Level ID",
        "Rating Level Name",
        "Loaded at (UTC)"
    FROM
        rating_level_renamed

), keyed AS (

    SELECT
        {{
            dbt_utils.generate_surrogate_key([
                '"Rating Level ID"'
            ])
        }} AS "Rating Level Key",
        "Rating Level ID",
        "Rating Level Name",
        "Loaded at (UTC)"
    FROM
        distinction

), final AS (

    SELECT
        "Rating Level Key",
        "Rating Level ID",
        "Rating Level Name",
        "Loaded at (UTC)"
    FROM
        keyed
        
)

SELECT * FROM final