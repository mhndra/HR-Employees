WITH source AS (

    SELECT * FROM {{ source('raw', 'education_levels') }}

), renamed AS (

    SELECT
        education_level_id::NUMBER(1, 0) AS education_level_id,
        TRIM(education_level_name)::VARCHAR(25) AS education_level_name
    FROM
        source

)

SELECT * FROM renamed