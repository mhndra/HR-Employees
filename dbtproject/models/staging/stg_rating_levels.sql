WITH source AS (

    SELECT * FROM {{ source('raw', 'rating_levels') }}

), renamed AS (

    SELECT
        rating_level_id::NUMBER(1, 0) AS rating_level_id,
        rating_level_name::VARCHAR(20) AS rating_level_name
    FROM
        source

)

SELECT * FROM renamed