WITH source AS (

    SELECT * FROM {{ source('bronze', 'education_level') }}

), renamed AS (

    SELECT
        CAST(EducationLevelID AS SMALLINT) AS "Education Level ID",
        CAST(TRIM(EducationLevel) AS VARCHAR(25)) AS "Education Level Name",
        CAST(CAST("Loaded at" AS DATETIMEOFFSET(0)) AT TIME ZONE 'UTC' AS DATETIME2(0)) AS "Loaded at (UTC)"
    FROM
        source

), final AS (

    SELECT
        "Education Level ID",
        "Education Level Name",
        "Loaded at (UTC)"
    FROM
        renamed

)

SELECT * FROM final