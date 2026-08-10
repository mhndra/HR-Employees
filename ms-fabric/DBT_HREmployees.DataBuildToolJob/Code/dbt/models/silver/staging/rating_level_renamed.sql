WITH source AS (

    SELECT * FROM {{ source('bronze', 'rating_level') }}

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

SELECT * FROM final