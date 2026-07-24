-- Auto Generated (Do not modify) AF1D9E8C022B0E9FECF5485F1E1D7E98DF4AA54B23E28E56FF8128A183E9DD5E
create view [silver].[rating_level_renamed] as WITH source AS (

    SELECT * FROM [LH_HREmployees].[bronze].[rating_level]

), renamed AS (

    SELECT
        CAST(RatingID AS SMALLINT) AS "Rating Level ID",
        CAST(TRIM(RatingLevel) AS VARCHAR(20)) AS "Rating Level Name",
        CAST(CAST("Loaded at" AS DATETIMEOFFSET(0)) AT TIME ZONE 'UTC' AS DATETIME2(0)) AS "Loaded at (UTC)"
    FROM
        source

), final AS (

    SELECT
        "Rating Level ID",
        "Rating Level Name",
        "Loaded at (UTC)"
    FROM
        renamed

)

SELECT * FROM final;