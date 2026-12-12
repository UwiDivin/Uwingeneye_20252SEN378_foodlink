/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Audit log review
*/

-- Show the latest attempts, including denied actions.
SELECT
    Audit_ID,
    Database_User,
    Attempt_Timestamp,
    Table_Name,
    Operation,
    Result,
    Details
FROM AUDIT_LOG
ORDER BY Attempt_Timestamp DESC;

-- Count allowed and denied attempts by user.
SELECT
    Database_User,
    Result,
    COUNT(*) AS Attempt_Count
FROM AUDIT_LOG
GROUP BY Database_User, Result
ORDER BY Database_User, Result;

-- Show denied attempts only.
SELECT
    Database_User,
    Attempt_Timestamp,
    Table_Name,
    Operation,
    Details
FROM AUDIT_LOG
WHERE Result = 'DENIED'
ORDER BY Attempt_Timestamp DESC;
