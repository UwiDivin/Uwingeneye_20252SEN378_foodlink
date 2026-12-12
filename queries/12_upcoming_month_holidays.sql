/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Show public holidays registered for the upcoming month
*/

SELECT
    Holiday_Name,
    Holiday_Date
FROM HOLIDAYS
WHERE Holiday_Date >= ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1)
  AND Holiday_Date <  ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 2)
ORDER BY Holiday_Date;
