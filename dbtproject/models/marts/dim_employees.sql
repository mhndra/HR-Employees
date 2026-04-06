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
        distance_from_home_km_by_employee,
        salary_by_employee,
        years_at_company_by_employee,
        years_in_most_recent_role_by_employee,
        years_since_last_promotion_by_employee,
        years_with_current_manager_by_employee,
        is_overtime,
        is_attrition
    FROM
        {{ ref('int_employees_enriched') }}

)

SELECT * FROM distinction