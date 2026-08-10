WITH source AS (

    SELECT * FROM {{ source('bronze', 'satisfied_level') }}

), renamed AS (

    SELECT
        CAST(SatisfactionID AS SMALLINT) AS "Satisfaction Level ID",
        CAST(SatisfactionLevel AS VARCHAR(20)) AS "Satisfaction Level Name",
        CAST(CAST("Loaded at" AS DATETIMEOFFSET(0)) AT TIME ZONE 'UTC' AS DATETIME2(0)) AS "Loaded at (UTC)"
    FROM 
        source

), final AS (

    SELECT
        "Satisfaction Level ID",
        "Satisfaction Level Name",
        "Loaded at (UTC)"
    FROM
        renamed

)

SELECT * FROM final