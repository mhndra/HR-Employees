-- Auto Generated (Do not modify) 0F737E71F3B5AF1DD4015A34B96C25C01C4CF68AB12CE6895E5C177B0D62EDED
create view [silver].[education_level_renamed] as WITH source AS (

    SELECT * FROM [LH_HREmployees].[bronze].[education_level]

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

SELECT * FROM final;