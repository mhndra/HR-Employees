-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "b393e926-bf58-9876-429f-52ebb37593fa",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "b393e926-bf58-9876-429f-52ebb37593fa",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- MARKDOWN ********************

-- ## 00 GRANT & DENY objects

-- CELL ********************

GRANT SELECT ON SCHEMA :: gold TO Sales, Technology
DENY SELECT ON WH_HREmployees.gold.dim_employees TO Sales, Technology

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT * FROM sys.fn_my_permissions('gold', 'Schema');

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT 
    pr.name AS user_name,
    perm.state_desc,
    perm.permission_name,
    CASE perm.class
        WHEN 0 THEN 'DATABASE'
        WHEN 3 THEN 'SCHEMA'
        WHEN 1 THEN 'OBJECT'
        ELSE perm.class_desc
    END AS target_type,
    CASE perm.class
        WHEN 0 THEN DB_NAME()
        WHEN 3 THEN SCHEMA_NAME(perm.major_id)
        WHEN 1 THEN OBJECT_SCHEMA_NAME(perm.major_id) + '.' + OBJECT_NAME(perm.major_id)
        ELSE CAST(perm.major_id AS VARCHAR)
    END AS target_name
FROM sys.database_permissions perm
JOIN sys.database_principals pr 
    ON perm.grantee_principal_id = pr.principal_id
WHERE pr.name != 'public';

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- MARKDOWN ********************

-- ## 01 Row-level security

-- CELL ********************

DROP SECURITY POLICY IF EXISTS YourSecurityPolicy;
DROP FUNCTION IF EXISTS Security.tvf_securitypredicate;
GO

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

CREATE FUNCTION Security.tvf_securitypredicate(@GroupName AS VARCHAR(100))
    RETURNS TABLE
WITH SCHEMABINDING
AS
    RETURN SELECT 1 AS tvf_securitypredicate_result
    WHERE EXISTS (
        SELECT 1 FROM Security.user_department_mapping
        WHERE groupName = @groupName
        AND userPrincipalName = USER_NAME()
    )
    OR USER_NAME() IN ('zynerta@zohomail.eu', 'topimhn@zohomail.eu')
GO

CREATE SECURITY POLICY YourSecurityPolicy
ADD FILTER PREDICATE Security.tvf_securitypredicate(Department)
ON gold.dim_employees_snapshot
WITH (STATE = ON)

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
