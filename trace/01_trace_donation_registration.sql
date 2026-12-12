/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Trace transaction A - donation registration
*/
SET SERVEROUTPUT ON;
BEGIN
    DBMS_SESSION.SESSION_TRACE_ENABLE(waits => TRUE, binds => TRUE);
    BEGIN
        DECLARE
            V_DONOR_ID DONOR.DONOR_ID%TYPE;
            V_ITEM_ID FOOD_ITEM.FOOD_ITEM_ID%TYPE;
            V_MESSAGE VARCHAR2(4000);
        BEGIN
            SELECT MIN(DONOR_ID) INTO V_DONOR_ID FROM DONOR;
            SELECT MIN(FOOD_ITEM_ID) INTO V_ITEM_ID FROM FOOD_ITEM;
            IF V_DONOR_ID IS NULL OR V_ITEM_ID IS NULL THEN
                RAISE_APPLICATION_ERROR(-20101, 'A donor and food item are required.');
            END IF;
            PR_REGISTER_DONATION(
                'TA' || TO_CHAR(SYSTIMESTAMP, 'FF6'),
                V_DONOR_ID, V_ITEM_ID, 2, 'kg', SYSDATE + 7, V_MESSAGE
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
