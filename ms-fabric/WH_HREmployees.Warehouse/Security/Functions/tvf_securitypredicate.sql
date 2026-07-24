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