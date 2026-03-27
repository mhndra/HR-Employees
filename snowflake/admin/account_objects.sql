/* Set context */
USE ROLE sysadmin;
USE WAREHOUSE snowflake_learning_wh;


/* Create warehouses */

-- Warehouse for data engineer: hre_de_wh
CREATE OR ALTER WAREHOUSE hre_de_wh
    WAREHOUSE_TYPE = STANDARD
    GENERATION = '2'
    WAREHOUSE_SIZE = XSMALL
    MIN_CLUSTER_COUNT = 1
    MAX_CLUSTER_COUNT = 2
    INITIALLY_SUSPENDED = TRUE
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    COMMENT = 'HR Employees warehouse for data engineer';

-- Warehouse for analyst: hre_analyst_wh
CREATE OR ALTER WAREHOUSE hre_analyst_wh
    WAREHOUSE_TYPE = STANDARD
    GENERATION = '2'
    WAREHOUSE_SIZE = XSMALL
    MIN_CLUSTER_COUNT = 1
    MAX_CLUSTER_COUNT = 2
    INITIALLY_SUSPENDED = TRUE
    AUTO_SUSPEND = 60
    AUTO_RESUME = TRUE
    COMMENT = 'HR Employees warehouse for analyst';


/* Create a database */
USE WAREHOUSE hre_de_wh;

-- Database: hr_employees
CREATE DATABASE IF NOT EXISTS hr_employees;


/* Create schemas */

-- Schema for specific user's development environment: dbt_<% ctx.env.user %>
CREATE SCHEMA IF NOT EXISTS hr_employees.dbt_<% ctx.env.user %>;

-- Schema for specific user's development environment in marts layer: dbt_<% ctx.env.user %>_marts
CREATE SCHEMA IF NOT EXISTS hr_employees.dbt_<% ctx.env.user %>_marts;

-- Schema for production environment: prod
CREATE SCHEMA IF NOT EXISTS hr_employees.prod;

-- Schema for production environment in marts layer: prod_marts
CREATE SCHEMA IF NOT EXISTS hr_employees.prod_marts;

-- Schema for observabilty: telemetry
CREATE SCHEMA IF NOT EXISTS hr_employees.telemetry;


/* Create a event table */

-- Event table: events
CREATE EVENT TABLE IF NOT EXISTS hr_employees.telemetry.events;

-- Set event table on database objects
ALTER DATABASE hr_employees SET EVENT_TABLE = hr_employees.telemetry.events;
ALTER DATABASE hr_employees SET LOG_LEVEL = DEBUG;