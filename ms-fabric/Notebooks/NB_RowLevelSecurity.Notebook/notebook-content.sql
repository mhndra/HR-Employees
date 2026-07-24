-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "71670425-e026-9a9a-4414-847af0e6e62e",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "71670425-e026-9a9a-4414-847af0e6e62e",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

GRANT SELECT ON [gold].[dim_employees_snapshot] TO [Sales];

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

DROP SCHEMA Security;
GO

CREATE SCHEMA Security;
GO

CREATE TABLE [Security].[group_membership] (
    "Group Name" VARCHAR(100),
    "Member User Principal Name" VARCHAR(200)
);
GO

INSERT INTO [Security].[group_membership] ("Group Name", "Member User Principal Name")
VALUES 
    ('Sales', 'dasimhn@zohomail.eu'),
    ('Technology', 'kaosmhn@zohomail.eu');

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
        SELECT 1 FROM [Security].[group_membership]
        WHERE "Group Name" = @GroupName
        AND "Member User Principal Name" = USER_NAME()
    )
    OR USER_NAME() IN ('zynerta@zohomail.eu', 'topimhn@zohomail.eu', 'jasmhn@zohomail.eu')

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

CREATE SECURITY POLICY YourSecurityPolicy
ADD FILTER PREDICATE Security.tvf_securitypredicate(Department)
ON [gold].[dim_employees_snapshot]
WITH (STATE = ON)

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

GRANT SELECT ON SCHEMA :: gold TO Sales
GRANT SELECT ON SCHEMA :: gold TO Technology
DENY SELECT ON OBJECT :: gold.dim_employees TO Sales
DENY SELECT ON OBJECT :: gold.dim_employees TO Technology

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

-- CELL ********************


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
