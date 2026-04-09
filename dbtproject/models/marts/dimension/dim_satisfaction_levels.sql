WITH distinction AS (

    SELECT DISTINCT
        satisfaction_level_key,
        satisfaction_level_name
    FROM
        {{ ref('stg_satisfaction_levels') }}

)

SELECT * FROM distinction