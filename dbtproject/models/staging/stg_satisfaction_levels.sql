WITH source AS (

    SELECT * FROM {{ source('raw', 'satisfaction_levels') }}

), renamed AS (

    SELECT
        satisfaction_level_id::NUMBER(1, 0) AS satisfaction_level_id,
        satisfaction_level_name::VARCHAR(20) AS satisfaction_level_name
    FROM 
        source

)

SELECT * FROM renamed