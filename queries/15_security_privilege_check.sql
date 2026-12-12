/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Review privileges granted to the application role
*/

SELECT
    GRANTEE,
    TABLE_NAME,
    PRIVILEGE
FROM USER_TAB_PRIVS
WHERE GRANTEE = 'FOODLINK_APP_ROLE'
ORDER BY TABLE_NAME, PRIVILEGE;
