WITH employees AS (

    SELECT * FROM {{ ref('stg_employees') }}

), education_levels AS (

    SELECT * FROM {{ ref('stg_education_levels') }}

), education_enriched AS (

    SELECT
        emp.employee_key,
        emp.first_name,
        emp.last_name,
        emp.gender,
        emp.age,
        emp.business_travel,
        emp.department,
        emp.distance_from_home_km,
        emp.state,
        emp.ethnicity,
        edu.education_level_name AS education_level,
        emp.education_field,
        emp.job_role,
        emp.marital_status,
        emp.salary,
        emp.stock_option_level,
        emp.is_overtime,
        emp.hire_date
    FROM
        employees AS emp
    JOIN
        education_levels AS edu
    ON
        emp.education_level_id = edu.education_level_id

)

SELECT
    employee_key,
    first_name,
    last_name,
    gender,
    ethnicity,
    marital_status,
    age,
    state,
    education_level,
    education_field,
    job_role,
    stock_option_level,
    department,
    business_travel,
    hire_date,
    distance_from_home_km,
    salary,
    is_overtime
FROM 
    education_enriched