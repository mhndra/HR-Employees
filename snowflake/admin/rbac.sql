/* Set context */
USE ROLE useradmin;
USE WAREHOUSE snowflake_learning_wh;


/* Create roles */

-- Role for data engineer: hre_de
CREATE OR ALTER ROLE hre_de
    COMMENT = 'HR Employees role for data engineer';

-- Role for analyst: hre_analyst
CREATE OR ALTER ROLE hre_analyst
    COMMENT = 'HR Employees role for analyst';


/* Create users */

-- User for analyst: powerbi31
CREATE USER IF NOT EXISTS powerbi31
    TYPE = SERVICE;
ALTER USER IF EXISTS powerbi31 SET RSA_PUBLIC_KEY = '<% rsa %>';
ALTER USER IF EXISTS powerbi31 SET  COMMENT = 'HR Employees user for analyst';
ALTER USER IF EXISTS powerbi31 SET DEFAULT_ROLE = hre_analyst;
ALTER USER IF EXISTS powerbi SET DEFAULT_WAREHOUSE = hre_analyst_wh;

-- User for specific data engineer: <% user %>
CREATE USER IF NOT EXISTS <% user %>
    PASSWORD = <% default_password %>
    MUST_CHANGE_PASSWORD = TRUE
    DEFAULT_ROLE = hre_de
    DEFAULT_WAREHOUSE = hre_de_wh
    COMMENT = 'HR Employees user for data engineer';


/* Grant roles to user or role */
USE ROLE securityadmin;

-- Grant role hre_analyst
GRANT ROLE hre_analyst TO USER powerbi31;
GRANT ROLE hre_analyst TO ROLE sysadmin;

-- Grant role hre_de
GRANT ROLE hre_de TO USER <% user %>;
GRANT ROLE hre_de TO ROLE sysadmin;


/* Grant privileges on objects to role hre_de */

-- On warehouse
GRANT ALL PRIVILEGES ON WAREHOUSE hre_de_wh TO ROLE hre_de;

-- On database
GRANT USAGE ON DATABASE hr_employees TO ROLE hre_de;

-- On schema
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.public TO ROLE hre_de;
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.dbt_<% user %> TO ROLE hre_de;
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.dbt_<% user %>_marts TO ROLE hre_de;
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.prod TO ROLE hre_de;
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.prod_marts TO ROLE hre_de;
GRANT ALL PRIVILEGES ON SCHEMA hr_employees.telemetry TO ROLE hre_de;

-- On all event tables
GRANT ALL PRIVILEGES ON ALL EVENT TABLES IN SCHEMA hr_employees.telemetry TO ROLE hre_de;

-- On future stages
GRANT ALL PRIVILEGES ON FUTURE STAGES IN SCHEMA hr_employees.public TO ROLE hre_de;

-- On future file formats
GRANT ALL PRIVILEGES ON FUTURE FILE FORMATS IN SCHEMA hr_employees.public TO ROLE hre_de;

-- On future views
GRANT ALL PRIVILEGES ON FUTURE VIEWS IN SCHEMA hr_employees.dbt_<% user %> TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE VIEWS IN SCHEMA hr_employees.prod TO ROLE hre_de;

-- On future tables
GRANT ALL PRIVILEGES ON FUTURE TABLES IN SCHEMA hr_employees.public TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE TABLES IN SCHEMA hr_employees.dbt_<% user %> TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE TABLES IN SCHEMA hr_employees.dbt_<% user %>_marts TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE TABLES IN SCHEMA hr_employees.prod TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE TABLES IN SCHEMA hr_employees.prod_marts TO ROLE hre_de;

-- On future dbt projects
GRANT ALL PRIVILEGES ON FUTURE DBT PROJECTS IN SCHEMA hr_employees.dbt_<% user %> TO ROLE hre_de;
GRANT ALL PRIVILEGES ON FUTURE DBT PROJECTS IN SCHEMA hr_employees.prod TO ROLE hre_de;

-- On integration
-- Add after creating the storage integration
GRANT USAGE ON INTEGRATION hr_employees_raw_storage TO ROLE hre_de;


/* Grant privileges on objects to role hre_analyt */

-- On warehouse
GRANT USAGE ON WAREHOUSE hre_analyst_wh TO ROLE hre_analyst;

-- On database
GRANT USAGE ON DATABASE hr_employees TO ROLE hre_analyst;

-- On schema
GRANT USAGE ON SCHEMA hr_employees.prod_marts TO ROLE hre_analyst;

-- On future tables
GRANT SELECT ON FUTURE TABLES IN SCHEMA hr_employees.prod_marts TO ROLE hre_analyst;

-- On future semantic views
GRANT SELECT ON FUTURE SEMANTIC VIEWS IN SCHEMA hr_employees.prod_marts TO ROLE hre_analyst;