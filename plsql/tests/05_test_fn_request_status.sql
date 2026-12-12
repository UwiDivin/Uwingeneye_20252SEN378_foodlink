-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 05_test_fn_request_status.sql
-- Purpose: Test the function that returns a food request's current status.

SET SERVEROUTPUT ON;

DECLARE
    V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
    V_STATUS FOOD_REQUEST.REQUEST_STATUS%TYPE;
BEGIN
    -- Select one existing request.
    SELECT REQUEST_ID
    INTO V_REQUEST_ID
    FROM FOOD_REQUEST
    WHERE ROWNUM = 1;

    V_STATUS := FN_REQUEST_STATUS(V_REQUEST_ID);

    DBMS_OUTPUT.PUT_LINE('Request ID: ' || V_REQUEST_ID);
    DBMS_OUTPUT.PUT_LINE('Current status: ' || V_STATUS);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Test needs at least one food request in FOOD_REQUEST.'
        );
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
