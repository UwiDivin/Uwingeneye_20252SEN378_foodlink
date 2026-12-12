/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Trace transaction B - review a food request
*/
SET SERVEROUTPUT ON;
BEGIN
    DBMS_SESSION.SESSION_TRACE_ENABLE(waits => TRUE, binds => TRUE);
    BEGIN
        DECLARE
            V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
            V_ADMIN_ID ADMINISTRATOR.ADMIN_ID%TYPE;
            V_FEEDBACK FOOD_REQUEST.FEEDBACK_MESSAGE%TYPE := 'Trace test';
            V_MESSAGE VARCHAR2(4000);
        BEGIN
            SELECT MIN(REQUEST_ID) INTO V_REQUEST_ID
            FROM FOOD_REQUEST WHERE REQUEST_STATUS = 'Pending';
            SELECT MIN(ADMIN_ID) INTO V_ADMIN_ID FROM ADMINISTRATOR;
            IF V_REQUEST_ID IS NULL OR V_ADMIN_ID IS NULL THEN
                RAISE_APPLICATION_ERROR(-20102,
                    'A pending request and administrator are required.');
            END IF;
            PR_REVIEW_REQUEST(
                V_REQUEST_ID, V_ADMIN_ID, 'Approved',
                V_FEEDBACK, NULL, V_MESSAGE
            );
            DBMS_OUTPUT.PUT_LINE(V_MESSAGE);
            ROLLBACK;
        END;
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            DBMS_SESSION.SESSION_TRACE_DISABLE;
            RAISE;
    END;
    DBMS_SESSION.SESSION_TRACE_DISABLE;
END;
/
