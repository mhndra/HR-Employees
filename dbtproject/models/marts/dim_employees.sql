WITH distinction AS (

    SELECT DISTINCT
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
        {{ ref('int_employees_enriched') }}

)

SELECT * FROM distinction