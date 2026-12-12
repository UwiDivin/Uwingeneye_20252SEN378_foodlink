-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 08_check_plsql_compilation.sql
-- Purpose: List compilation status and any errors for this phase's PL/SQL objects.

SET SERVEROUTPUT ON;

-- Show the compilation status of the procedures, functions and package.
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME IN (
    'PR_REGISTER_DONATION',
    'PR_REVIEW_REQUEST',
    'PR_ASSIGN_DONATION',
    'FN_AVAILABLE_QUANTITY',
    'FN_REQUEST_TOTAL',
    'FN_REQUEST_STATUS',
    'PKG_FOODLINK_UTILS'
)
ORDER BY OBJECT_TYPE, OBJECT_NAME;

-- Show compilation errors. No rows should be returned.
SELECT NAME, TYPE, LINE, POSITION, TEXT
FROM USER_ERRORS
WHERE NAME IN (
    'PR_REGISTER_DONATION',
    'PR_REVIEW_REQUEST',
    'PR_ASSIGN_DONATION',
    'FN_AVAILABLE_QUANTITY',
    'FN_REQUEST_TOTAL',
    'FN_REQUEST_STATUS',
    'PKG_FOODLINK_UTILS'
)
ORDER BY NAME, SEQUENCE;
