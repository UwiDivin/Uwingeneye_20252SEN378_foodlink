-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 02_test_pr_review_request.sql
-- Purpose: Test request approval and confirm that ROLLBACK restores the data.

SET SERVEROUTPUT ON;

DECLARE
    V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
    V_ADMIN_ID ADMINISTRATOR.ADMIN_ID%TYPE;
    V_FEEDBACK FOOD_REQUEST.FEEDBACK_MESSAGE%TYPE :=
        ' Your request has been approved. ';
    V_REJECTION_REASON FOOD_REQUEST.REJECTION_REASON%TYPE;
    V_MESSAGE VARCHAR2(200);
    V_STATUS FOOD_REQUEST.REQUEST_STATUS%TYPE;
BEGIN
    -- Find one pending request and one administrator for the test.
    SELECT REQUEST_ID
    INTO V_REQUEST_ID
    FROM FOOD_REQUEST
    WHERE REQUEST_STATUS = 'Pending'
      AND ROWNUM = 1;

    SELECT ADMIN_ID
    INTO V_ADMIN_ID
    FROM ADMINISTRATOR
    WHERE ROWNUM = 1;

    -- Review the request.
    PR_REVIEW_REQUEST(
        P_REQUEST_ID => V_REQUEST_ID,
        P_ADMIN_ID => V_ADMIN_ID,
        P_REQUEST_STATUS => 'Approved',
        P_FEEDBACK => V_FEEDBACK,
        P_REJECTION_REASON => V_REJECTION_REASON,
        P_MESSAGE => V_MESSAGE
    );

    DBMS_OUTPUT.PUT_LINE(V_MESSAGE);
    DBMS_OUTPUT.PUT_LINE('Feedback saved: ' || V_FEEDBACK);

    SELECT REQUEST_STATUS
    INTO V_STATUS
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = V_REQUEST_ID;

    DBMS_OUTPUT.PUT_LINE('Status before rollback: ' || V_STATUS);

    -- Undo the test update.
    ROLLBACK;

    SELECT REQUEST_STATUS
    INTO V_STATUS
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = V_REQUEST_ID;

    DBMS_OUTPUT.PUT_LINE('Status after rollback: ' || V_STATUS);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(
            'Test needs at least one pending request and one administrator.'
        );
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
