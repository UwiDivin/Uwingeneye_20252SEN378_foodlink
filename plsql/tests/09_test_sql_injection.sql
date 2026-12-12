/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Test that user input is treated as data, not executable SQL
*/

SET SERVEROUTPUT ON;

DECLARE
    V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
    V_ADMIN_ID ADMINISTRATOR.ADMIN_ID%TYPE;
    V_FEEDBACK FOOD_REQUEST.FEEDBACK_MESSAGE%TYPE :=
        'x'' OR ''1''=''1 --';
    V_MESSAGE VARCHAR2(4000);
    V_SAVED_FEEDBACK FOOD_REQUEST.FEEDBACK_MESSAGE%TYPE;
BEGIN
    SELECT MIN(REQUEST_ID)
    INTO V_REQUEST_ID
    FROM FOOD_REQUEST
    WHERE REQUEST_STATUS = 'Pending';

    SELECT MIN(ADMIN_ID)
    INTO V_ADMIN_ID
    FROM ADMINISTRATOR;

    IF V_REQUEST_ID IS NULL OR V_ADMIN_ID IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20100,
            'A pending request and an administrator are needed for this test.'
        );
    END IF;

    SAVEPOINT BEFORE_INJECTION_TEST;

    PR_REVIEW_REQUEST(
        V_REQUEST_ID,
        V_ADMIN_ID,
        'Approved',
        V_FEEDBACK,
        NULL,
        V_MESSAGE
    );

    SELECT FEEDBACK_MESSAGE
    INTO V_SAVED_FEEDBACK
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = V_REQUEST_ID;

    IF V_SAVED_FEEDBACK = 'x'' OR ''1''=''1 --' THEN
        DBMS_OUTPUT.PUT_LINE(
            'PASS: The injection string was saved as ordinary text.'
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'FAIL: The feedback value was not stored as expected.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(V_MESSAGE);
    ROLLBACK TO BEFORE_INJECTION_TEST;
    DBMS_OUTPUT.PUT_LINE('Test changes rolled back.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test could not complete: ' || SQLERRM);
END;
/
