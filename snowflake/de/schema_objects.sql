/* Set context */
USE ROLE hre_de;
USE WAREHOUSE hre_de_wh;


/* Create a file format */

-- File format for CSV: csv_header_dq
CREATE OR ALTER FILE FORMAT hr_employees.public.csv_header_dq
    TYPE = CSV
    SKIP_HEADER = 1
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    COMMENT = 'CSV file format configuration';


/* Create a stage */

-- Internal stage for raw data: hr_dataset
CREATE OR ALTER STAGE hr_employees.public.hr_dataset
    ENCRYPTION = (TYPE = 'SNOWFLAKE_SSE')
    FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq)
    DIRECTORY = ( 
        ENABLE = TRUE
        AUTO_REFRESH = TRUE
    )
    COMMENT = 'HR Employees raw data';

-- External stage for raw data: hr_employees_raw_data
CREATE OR ALTER STAGE hr_employees.public.hr_employees_raw_data
    URL                 = 's3://hr-employees-raw-data/'
    STORAGE_INTEGRATION = hr_employees_raw_storage
    DIRECTORY = ( 
        ENABLE = TRUE
        AUTO_REFRESH = TRUE
    )
    COMMENT = 'HR Employees raw data in AWS S3';


/* Create tables */

-- Table for employee raw data : employees
CREATE TABLE IF NOT EXISTS hr_employees.public.employees (
    employee_id STRING,
    first_name STRING,
    last_name STRING,
    gender STRING,
    age FLOAT,
    business_travel STRING,
    department STRING,
    distance_from_home_km FLOAT,
    state STRING,
    ethnicity STRING,
    education FLOAT,
    education_field STRING,
    job_role STRING,
    marital_status STRING,
    salary FLOAT,
    stock_option_level FLOAT,
    overtime STRING,
    hire_date STRING,
    attrition STRING,
    years_at_company FLOAT,
    years_in_most_recent_role FLOAT,
    years_since_last_promotion FLOAT,
    years_with_current_manager FLOAT
);
ALTER TABLE IF EXISTS hr_employees.public.employees SET DATA_RETENTION_TIME_IN_DAYS = 60;

-- Table for education level raw data : education_levels
CREATE TABLE IF NOT EXISTS hr_employees.public.education_levels (
    education_level_id FLOAT,
    education_level_name STRING
);
ALTER TABLE IF EXISTS hr_employees.public.education_levels SET DATA_RETENTION_TIME_IN_DAYS = 60;

-- Table for performance rating raw data : performance_ratings
CREATE TABLE IF NOT EXISTS hr_employees.public.performance_ratings (
    performance_id STRING,
    employee_id STRING,
    review_date STRING,
    environment_satisfaction FLOAT,
    job_satisfaction FLOAT,
    relationship_satisfaction FLOAT,
    training_opportunities_within_year FLOAT,
    training_opportunities_taken FLOAT,
    work_life_balance_satisfaction FLOAT,
    self_rating FLOAT,
    manager_rating FLOAT
);
ALTER TABLE IF EXISTS hr_employees.public.performance_ratings SET DATA_RETENTION_TIME_IN_DAYS = 60;

-- Table for rating level raw data : rating_levels
CREATE TABLE IF NOT EXISTS hr_employees.public.rating_levels (
    rating_level_id FLOAT,
    rating_level_name STRING
);
ALTER TABLE IF EXISTS hr_employees.public.rating_levels SET DATA_RETENTION_TIME_IN_DAYS = 60;

-- Table for satisfaction level raw data : satisfaction_levels
CREATE TABLE IF NOT EXISTS hr_employees.public.satisfaction_levels (
    satisfaction_level_id FLOAT,
    satisfaction_level_name STRING
);
ALTER TABLE IF EXISTS hr_employees.public.satisfaction_levels SET DATA_RETENTION_TIME_IN_DAYS = 60;


/* Create pipes */

-- Pipe for employees folder: pipe_employees
CREATE PIPE IF NOT EXISTS hr_employees.public.pipe_employees
    AUTO_INGEST = TRUE
AS
    COPY INTO hr_employees.public.employees
    FROM @hr_employees.public.hr_employees_raw_data/employees/
FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq);

-- Pipe for employees folder: pipe_education_levels
CREATE PIPE IF NOT EXISTS hr_employees.public.pipe_education_levels
    AUTO_INGEST = TRUE
AS
    COPY INTO hr_employees.public.education_levels
    FROM @hr_employees.public.hr_employees_raw_data/education_levels/
FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq);

-- Pipe for employees folder: pipe_performance_ratings
CREATE PIPE IF NOT EXISTS hr_employees.public.pipe_performance_ratings
    AUTO_INGEST = TRUE
AS
    COPY INTO hr_employees.public.performance_ratings
    FROM @hr_employees.public.hr_employees_raw_data/performance_ratings/
FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq);

-- Pipe for employees folder: pipe_rating_levels
CREATE PIPE IF NOT EXISTS hr_employees.public.pipe_rating_levels
    AUTO_INGEST = TRUE
AS
    COPY INTO hr_employees.public.rating_levels
    FROM @hr_employees.public.hr_employees_raw_data/rating_levels/
FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq);

-- Pipe for employees folder: pipe_satisfaction_levels
CREATE PIPE IF NOT EXISTS hr_employees.public.pipe_satisfaction_levels
    AUTO_INGEST = TRUE
AS
    COPY INTO hr_employees.public.satisfaction_levels
    FROM @hr_employees.public.hr_employees_raw_data/satisfaction_levels/
FILE_FORMAT = (FORMAT_NAME = hr_employees.public.csv_header_dq);


/* Load raw data to table respectively */

-- To employees table
COPY INTO hr_employees.public.employees
FROM @hr_employees.public.hr_dataset/Employee.csv;

-- To education_levels table
COPY INTO hr_employees.public.education_levels
FROM @hr_employees.public.hr_dataset/EducationLevel.csv;

-- To performance_ratings table
COPY INTO hr_employees.public.performance_ratings
FROM @hr_employees.public.hr_dataset/PerformanceRating.csv;

-- To rating_levels table
COPY INTO hr_employees.public.rating_levels
FROM @hr_employees.public.hr_dataset/RatingLevel.csv;

-- To satisfaction_levels table
COPY INTO hr_employees.public.satisfaction_levels
FROM @hr_employees.public.hr_dataset/SatisfiedLevel.csv;