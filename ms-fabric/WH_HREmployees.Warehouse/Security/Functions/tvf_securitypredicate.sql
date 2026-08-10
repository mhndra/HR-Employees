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