WITH distinction AS (

    SELECT DISTINCT
        rating_level_key,
        rating_level_name
    FROM
        {{ ref('stg_rating_levels') }}

)

SELECT * FROM distinction