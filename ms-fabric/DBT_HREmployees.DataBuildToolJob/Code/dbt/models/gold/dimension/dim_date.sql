{{ 
    config(
        materialized='table'
    )
}}

WITH employee_enriched AS (

    SELECT * FROM {{ ref('employee_enriched') }}

), performance_rating_renamed AS (

    SELECT * FROM {{ ref('performance_rating_renamed') }}

), date_enriched AS (

    SELECT
        "Hire Date" AS Date,
        DAY("Hire Date") AS Day,
        CAST(DATENAME(month, "Hire Date") AS VARCHAR(10)) AS Month,
        CAST(
            'Qtr ' + CAST(DATEPART(quarter, "Hire Date") AS VARCHAR(1))
            AS VARCHAR(5)
        ) AS Quarter,
        YEAR("Hire Date") AS Year
    FROM
        employee_enriched
    UNION
    SELECT
        "Review Date" AS Date,
        DAY("Review Date") AS Day,
        CAST(DATENAME(month, "Review Date") AS VARCHAR(10)) AS Month,
        CAST(
            'Qtr ' + CAST(DATEPART(quarter, "Review Date") AS VARCHAR(1))
            AS VARCHAR(5)
        ) AS Quarter,
        YEAR("Review Date") AS Year
    FROM
        performance_rating_renamed

), final AS (

    SELECT
        Date,
        Day,
        Month,
        Quarter,
        Year
    FROM
        date_enriched

)

SELECT * FROM final