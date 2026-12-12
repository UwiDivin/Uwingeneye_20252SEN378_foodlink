-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 04_test_fn_request_total.sql
-- Purpose: Test the total quantity function with a request that has assigned donations.

SET SERVEROUTPUT ON;

DECLARE
    V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
    V_TOTAL_QUANTITY NUMBER;
BEGIN
    -- Find a request that has at least one linked donation.
    SELECT REQUEST_ID
    INTO V_REQUEST_ID
    FROM REQUEST_DONATION
    WHERE ROWNUM = 1;

    V_TOTAL_QUANTITY := FN_REQUEST_TOTAL(V_REQUEST_ID);

    DBMS_OUTPUT.PUT_LINE('Request ID: ' || V_REQUEST_ID);
    DBMS_OUTPUT.PUT_LINE('Total requested allocation: ' || V_TOTAL_QUANTITY);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Test needs at least one request with an assigned donation.'
        );
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
