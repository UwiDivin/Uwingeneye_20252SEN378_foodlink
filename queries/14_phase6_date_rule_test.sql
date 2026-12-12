/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Test the date-check function with a weekday and weekend date
*/

SELECT
    TRUNC(SYSDATE, 'IW') AS MONDAY_TEST_DATE,
    FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE, 'IW')) AS MONDAY_RESULT,
    TRUNC(SYSDATE, 'IW') + 5 AS SATURDAY_TEST_DATE,
    FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE, 'IW') + 5) AS SATURDAY_RESULT
FROM DUAL;
