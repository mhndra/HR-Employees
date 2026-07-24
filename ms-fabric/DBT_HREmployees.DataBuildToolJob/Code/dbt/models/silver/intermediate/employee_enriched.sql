WITH employee_renamed AS (

    SELECT * FROM {{ ref('employee_renamed') }}

), education_level_renamed AS (

    SELECT * FROM {{ ref('education_level_renamed') }}

), education_enriched AS (

    SELECT
        em."Employee ID",
        em."Full Name",
        em.Gender,
        em.Age,
        em."Age Bin",
        em."Age Bin Sorting",
        em."Business Travel",
        em.Department,
        em."Distance from Employee Home (km)",
        em.State,
        em.Ethnicity,
        ed."Education Level Name" AS "Education Level",
        em."Education Field",
        em."Job Role",
        em."Marital Status",
        em."Employee Salary",
        em."Stock Option Level",
        em."Is Overtime",
        em."Hire Date",
        em."Is Attrition",
        em."Employee at Company (year)",
        em."Employee in Most Recent Role (year)",
        em."Employee Since Last Promotion (year)",
        em."Employee with Current Manager (year)",
        em."Loaded at (UTC)"
    FROM
        employee_renamed AS em
    LEFT JOIN
        education_level_renamed AS ed
    ON
        em."Education Level ID" = ed."Education Level ID"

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
        "Education Level",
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
        education_enriched

)

SELECT * FROM final