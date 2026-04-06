WITH source AS (

    SELECT * FROM {{ source('raw', 'employees') }}

), renamed AS (

    SELECT
        employee_id::VARCHAR(9) AS employee_key,
        first_name::VARCHAR(15) AS first_name,
        last_name::VARCHAR(30) AS last_name,
        gender::VARCHAR(20) AS gender,
        age::NUMBER(2, 0) AS age,
        business_travel::VARCHAR(20) AS business_travel,
        department::VARCHAR(20) AS department,
        distance_from_home_km::NUMBER(3, 0) AS distance_from_home_km_by_employee,
        state::VARCHAR(5) AS state,
        TRIM(ethnicity)::VARCHAR(35) AS ethnicity,
        education::NUMBER(1, 0) AS education_level_id,
        TRIM(education_field)::VARCHAR(20) AS education_field,
        job_role::VARCHAR(25) AS job_role,
        marital_status::VARCHAR(10) AS marital_status,
        salary::NUMBER(6, 0) AS salary_by_employee,
        stock_option_level::NUMBER(1, 0) AS stock_option_level,
        CASE
            WHEN overtime = 'Yes' THEN 1
            WHEN overtime = 'No' THEN 0
            ELSE -1
        END::NUMBER(1, 0) AS is_overtime,
        hire_date::DATE AS hire_date,
        CASE
            WHEN attrition = 'Yes' THEN 1
            WHEN attrition = 'No' THEN 0
            ELSE -1
        END::NUMBER(1, 0) AS is_attrition,
        years_at_company::NUMBER(2, 0) AS years_at_company_by_employee,
        years_in_most_recent_role::NUMBER(2, 0) AS years_in_most_recent_role_by_employee,
        years_since_last_promotion::NUMBER(2, 0) AS years_since_last_promotion_by_employee,
        years_with_current_manager::NUMBER(2, 0) AS years_with_current_manager_by_employee
    FROM 
        source

)

SELECT * FROM renamed