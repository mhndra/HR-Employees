-- Auto Generated (Do not modify) FBF564DAB404B802EC1860CF72F54B70D8EE6CBC081DC814061A7786066A935E
create view [silver].[employee_renamed] as WITH source AS (

    SELECT * FROM [LH_HREmployees].[bronze].[employee]

), renamed AS (

    SELECT
        CAST(EmployeeID AS VARCHAR(9)) AS "Employee ID",
        CAST(CONCAT(FirstName, ' ', LastName) AS VARCHAR(15)) AS "Full Name",
        CAST(Gender AS VARCHAR(20)) AS Gender,
        CAST(Age AS SMALLINT) AS Age,
        CAST(TRIM(BusinessTravel) AS VARCHAR(20)) AS "Business Travel",
        CAST(Department AS VARCHAR(20)) AS Department,
        CAST("DistanceFromHome (KM)" AS SMALLINT) AS "Distance from Employee Home (km)",
        CAST(State AS VARCHAR(5)) AS State,
        CAST(TRIM(Ethnicity) AS VARCHAR(35)) AS Ethnicity,
        CAST(Education AS SMALLINT) AS "Education Level ID",
        CAST(TRIM(EducationField) AS VARCHAR(20)) AS "Education Field",
        CAST(JobRole AS VARCHAR(25)) AS "Job Role",
        CAST(MaritalStatus AS VARCHAR(10)) AS "Marital Status",
        CAST(Salary AS INT) AS "Employee Salary",
        CAST(StockOptionLevel AS SMALLINT) AS "Stock Option Level",
        CAST(OverTime AS VARCHAR(3)) AS "Is Overtime",
        CAST(HireDate AS DATE) AS "Hire Date",
        CAST(Attrition AS VARCHAR(3)) AS "Is Attrition",
        CAST(YearsAtCompany AS SMALLINT) AS "Employee at Company (year)",
        CAST(YearsInMostRecentRole AS SMALLINT) AS "Employee in Most Recent Role (year)",
        CAST(YearsSinceLastPromotion AS SMALLINT) AS "Employee Since Last Promotion (year)",
        CAST(YearsWithCurrManager AS SMALLINT) AS "Employee with Current Manager (year)",
        CAST(CAST("Loaded at" AS DATETIMEOFFSET(0)) AT TIME ZONE 'UTC' AS DATETIME2(0)) AS "Loaded at (UTC)"
    FROM 
        source

), insert_conditional_columns AS (

    SELECT
        "Employee ID",
        "Full Name",
        Gender,
        Age,
        -- Insert age bin/age cateogry
        CAST(
            CASE
                WHEN Age < 30 THEN '20-29'
                WHEN Age < 40 THEN '30-39'
                WHEN Age < 50 THEN '40-49'
                ELSE '50<='
            END
            AS VARCHAR(5)
        ) AS "Age Bin",
        -- -- Insert age bin sorting
        CAST(
            CASE
                WHEN Age < 30 THEN 1
                WHEN Age < 40 THEN 2
                WHEN Age < 50 THEN 3
                ELSE 4
            END
            AS SMALLINT
        ) AS "Age Bin Sorting",
        "Business Travel",
        Department,
        "Distance from Employee Home (km)",
        State,
        Ethnicity,
        "Education Level ID",
        "Education Field",
        "Job Role",
        "Marital Status",
        "Employee Salary",
        "Stock Option Level",
        "Is Overtime",
        "Hire Date",
        "Is Attrition",
        "Employee at Company (year)",
        "Employee in Most Recent Role (year)",
        "Employee Since Last Promotion (year)",
        "Employee with Current Manager (year)",
        "Loaded at (UTC)"
    FROM
        renamed

), final AS (

    SELECT
        "Employee ID",
        "Full Name",
        Gender,
        Age,
        "Age Bin",
        "Age Bin Sorting",
        "Business Travel",
        Department,
        "Distance from Employee Home (km)",
        State,
        Ethnicity,
        "Education Level ID",
        "Education Field",
        "Job Role",
        "Marital Status",
        "Employee Salary",
        "Stock Option Level",
        "Is Overtime",
        "Hire Date",
        "Is Attrition",
        "Employee at Company (year)",
        "Employee in Most Recent Role (year)",
        "Employee Since Last Promotion (year)",
        "Employee with Current Manager (year)",
        "Loaded at (UTC)"
    FROM
        insert_conditional_columns

)

SELECT * FROM final;