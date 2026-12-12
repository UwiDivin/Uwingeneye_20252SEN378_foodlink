-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 07_test_transactions.sql
-- Purpose: Demonstrate SAVEPOINT, ROLLBACK TO SAVEPOINT, ROLLBACK and COMMIT.

SET SERVEROUTPUT ON;

DECLARE
    V_DONATION_ID DONATION.DONATION_ID%TYPE;
    V_ORIGINAL_QUANTITY DONATION.QUANTITY%TYPE;
    V_CHECK_QUANTITY DONATION.QUANTITY%TYPE;
BEGIN
    -- Select one donation to use for the transaction demonstration.
    SELECT DONATION_ID, QUANTITY
    INTO V_DONATION_ID, V_ORIGINAL_QUANTITY
    FROM DONATION
    WHERE ROWNUM = 1
    FOR UPDATE;

    DBMS_OUTPUT.PUT_LINE('Donation used: ' || V_DONATION_ID);
    DBMS_OUTPUT.PUT_LINE('Original quantity: ' || V_ORIGINAL_QUANTITY);

    -- First update, then create a savepoint.
    UPDATE DONATION
    SET QUANTITY = QUANTITY + 1
    WHERE DONATION_ID = V_DONATION_ID;

    SAVEPOINT AFTER_FIRST_UPDATE;

    -- Second update, then undo only this second update.
    UPDATE DONATION
    SET QUANTITY = QUANTITY + 1
    WHERE DONATION_ID = V_DONATION_ID;

    ROLLBACK TO AFTER_FIRST_UPDATE;

    SELECT QUANTITY
    INTO V_CHECK_QUANTITY
    FROM DONATION
    WHERE DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Quantity after rollback to savepoint: ' || V_CHECK_QUANTITY
    );

    -- Undo the first update too.
    ROLLBACK;

    SELECT QUANTITY
    INTO V_CHECK_QUANTITY
    FROM DONATION
    WHERE DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Quantity after full rollback: ' || V_CHECK_QUANTITY
    );

    -- Commit a no-change update to demonstrate COMMIT safely.
    UPDATE DONATION
    SET QUANTITY = QUANTITY
    WHERE DONATION_ID = V_DONATION_ID;

    COMMIT;

    SELECT QUANTITY
    INTO V_CHECK_QUANTITY
    FROM DONATION
    WHERE DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Quantity after commit: ' || V_CHECK_QUANTITY
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test needs at least one donation.');
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Transaction test failed: ' || SQLERRM);
        RAISE;
END;
/
