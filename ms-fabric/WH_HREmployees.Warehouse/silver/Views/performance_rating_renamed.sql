-- Auto Generated (Do not modify) EBAA950BB006C1C76310461CD4C5418418AE15B6E58D1DAD70BF4BB20679E417
create view [silver].[performance_rating_renamed] as WITH source AS (

    SELECT * FROM [LH_HREmployees].[bronze].[performance_rating]

), renamed AS (

    SELECT
        CAST(PerformanceID AS VARCHAR(6)) AS "Performance ID",
        CAST(EmployeeID AS VARCHAR(9)) AS "Employee ID",
        -- Converting ReviewDate column to date format 'mm/dd/yyyy'
        CONVERT(DATE, ReviewDate, 101) AS "Review Date",
        CAST(EnvironmentSatisfaction AS SMALLINT) AS "Environment Satisfaction Level",
        CAST(JobSatisfaction AS SMALLINT) AS "Job Satisfaction Level",
        CAST(RelationshipSatisfaction AS SMALLINT) AS "Relationship Satisfaction Level",
        CAST(TrainingOpportunitiesWithinYear AS SMALLINT) AS "Training Opportunities within Year",
        CAST(TrainingOpportunitiesTaken AS SMALLINT) AS "Training Opportunities Taken",
        CAST(WorkLifeBalance AS SMALLINT) AS "Work Life Balance Satisfaction Level",
        CAST(SelfRating AS SMALLINT) AS "Self Rating Level",
        CAST(ManagerRating AS SMALLINT) AS "Manager Rating Level",
        CAST(CAST("Loaded at" AS DATETIMEOFFSET(0)) AT TIME ZONE 'UTC' AS DATETIME2(0)) AS "Loaded at (UTC)"
    FROM
        source

), final AS (

    SELECT
        "Performance ID",
        "Employee ID",
        "Review Date",
        "Environment Satisfaction Level",
        "Job Satisfaction Level",
        "Relationship Satisfaction Level",
        "Training Opportunities within Year",
        "Training Opportunities Taken",
        "Work Life Balance Satisfaction Level",
        "Self Rating Level",
        "Manager Rating Level",
        "Loaded at (UTC)"
    FROM
        renamed

)

SELECT * FROM final;