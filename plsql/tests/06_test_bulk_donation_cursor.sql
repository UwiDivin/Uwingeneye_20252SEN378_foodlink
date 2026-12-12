-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 06_test_bulk_donation_cursor.sql
-- Purpose: Check that no expired active donations remain marked Available.

SET SERVEROUTPUT ON;

DECLARE
    V_REMAINING_COUNT NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO V_REMAINING_COUNT
    FROM DONATION
    WHERE AVAILABILITY_STATUS = 'Available'
      AND RECORD_STATUS = 'Active'
      AND EXPIRY_DATE < SYSDATE;

    DBMS_OUTPUT.PUT_LINE(
        'Expired donations still marked Available: ' || V_REMAINING_COUNT
    );

    IF V_REMAINING_COUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Check passed.');
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'Run 09_bulk_donation_cursor.sql to update these donations.'
        );
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Check failed: ' || SQLERRM);
END;
/
