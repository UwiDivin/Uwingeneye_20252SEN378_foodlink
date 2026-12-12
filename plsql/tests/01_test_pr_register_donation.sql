-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 01_test_pr_register_donation.sql
-- Purpose: Test donation registration and roll back the test record.

SET SERVEROUTPUT ON;

DECLARE
    V_DONOR_ID DONOR.DONOR_ID%TYPE;
    V_ITEM_ID FOOD_ITEM.FOOD_ITEM_ID%TYPE;
    V_DONATION_ID DONATION.DONATION_ID%TYPE;
    V_MESSAGE VARCHAR2(200);
    V_COUNT NUMBER;
BEGIN
    -- Get an existing donor and food item for the test.
    SELECT DONOR_ID
    INTO V_DONOR_ID
    FROM DONOR
    WHERE ROWNUM = 1;

    SELECT FOOD_ITEM_ID
    INTO V_ITEM_ID
    FROM FOOD_ITEM
    WHERE ROWNUM = 1;

    -- Make a temporary ID for this test.
    V_DONATION_ID := 'T' || TO_CHAR(SYSTIMESTAMP, 'FF6');

    -- Call the procedure.
    PR_REGISTER_DONATION(
        P_DONATION_ID => V_DONATION_ID,
        P_DONOR_ID => V_DONOR_ID,
        P_FOOD_ITEM_ID => V_ITEM_ID,
        P_QUANTITY => 5,
        P_UNIT => 'kg',
        P_EXPIRY_DATE => SYSDATE + 5,
        P_MESSAGE => V_MESSAGE
    );

    DBMS_OUTPUT.PUT_LINE(V_MESSAGE);

    -- Confirm that the donation was inserted.
    SELECT COUNT(*)
    INTO V_COUNT
    FROM DONATION
    WHERE DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE('Rows inserted: ' || V_COUNT);

    -- Undo the test so the database stays as it was.
    ROLLBACK;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM DONATION
    WHERE DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE('Rows after rollback: ' || V_COUNT);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(
            'Test could not run: add at least one donor and one food item first.'
        );
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
