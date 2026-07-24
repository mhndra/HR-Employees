{{ 
    config(
        unique_key='"Employee Key"'
    )
}}

WITH employee_enriched AS (

    SELECT * FROM {{ ref('employee_enriched') }}

    {% if is_incremental() %}  
    WHERE "Loaded at (UTC)" > (SELECT MAX("Loaded at (UTC)") FROM {{ this }})
    {% endif %}

), distinction AS (

    SELECT DISTINCT
        "Employee ID",
        "Full Name",
        Gender,
        Ethnicity,
        "Marital Status",
        Age,
        "Age Bin",
        "Age Bin Sorting",
        State,
        "Education Level",
        "Education Field",
        "Job Role",
        "Stock Option Level",
        Department,
        "Business Travel",
        "Hire Date",
        "Distance from Employee Home (km)",
        "Employee Salary",
        "Employee at Company (year)",
        "Employee in Most Recent Role (year)",
        "Employee Since Last Promotion (year)",
        "Employee with Current Manager (year)",
        "Is Overtime",
        "Is Attrition",
        "Loaded at (UTC)"
    FROM
        employee_enriched

), keyed AS (

    SELECT
        {{ 
            dbt_utils.generate_surrogate_key([
                '"Employee ID"'
            ])
        }} AS "Employee Key",
        "Employee ID",
        "Full Name",
        Gender,
        Ethnicity,
        "Marital Status",
        Age,
        "Age Bin",
        "Age Bin Sorting",
        State,
        "Education Level",
        "Education Field",
        "Job Role",
        "Stock Option Level",
        Department,
        "Business Travel",
        "Hire Date",
        "Distance from Employee Home (km)",
        "Employee Salary",
        "Employee at Company (year)",
        "Employee in Most Recent Role (year)",
        "Employee Since Last Promotion (year)",
        "Employee with Current Manager (year)",
        "Is Overtime",
        "Is Attrition",
        "Loaded at (UTC)"
    FROM
        distinction

), final AS (

    SELECT
        "Employee Key",
        "Employee ID",
        "Full Name",
        Gender,
        Ethnicity,
        "Marital Status",
        Age,
        "Age Bin",
        "Age Bin Sorting",
        State,
        "Education Level",
        "Education Field",
        "Job Role",
        "Stock Option Level",
        Department,
        "Business Travel",
        "Hire Date",
        "Distance from Employee Home (km)",
        "Employee Salary",
        "Employee at Company (year)",
        "Employee in Most Recent Role (year)",
        "Employee Since Last Promotion (year)",
        "Employee with Current Manager (year)",
        "Is Overtime",
        "Is Attrition",
        "Loaded at (UTC)"
    FROM
        keyed

)

SELECT * FROM final