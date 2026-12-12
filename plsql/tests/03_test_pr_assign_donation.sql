-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 03_test_pr_assign_donation.sql
-- Purpose: Test donation assignment and confirm ROLLBACK removes the test link.

SET SERVEROUTPUT ON;

DECLARE
    V_REQUEST_ID FOOD_REQUEST.REQUEST_ID%TYPE;
    V_DONATION_ID DONATION.DONATION_ID%TYPE;
    V_MESSAGE VARCHAR2(200);
    V_ASSIGNMENT_COUNT NUMBER;
BEGIN
    -- Find an approved request and an eligible donation not already linked.
    SELECT R.REQUEST_ID, D.DONATION_ID
    INTO V_REQUEST_ID, V_DONATION_ID
    FROM FOOD_REQUEST R
    CROSS JOIN DONATION D
    WHERE R.REQUEST_STATUS = 'Approved'
      AND D.AVAILABILITY_STATUS = 'Available'
      AND D.RECORD_STATUS = 'Active'
      AND (D.EXPIRY_DATE IS NULL OR D.EXPIRY_DATE >= SYSDATE)
      AND NOT EXISTS (
          SELECT 1
          FROM REQUEST_DONATION RD
          WHERE RD.REQUEST_ID = R.REQUEST_ID
            AND RD.DONATION_ID = D.DONATION_ID
      )
      AND ROWNUM = 1;

    PR_ASSIGN_DONATION(
        P_REQUEST_ID => V_REQUEST_ID,
        P_DONATION_ID => V_DONATION_ID,
        P_PICKUP_DATE => SYSDATE + 1,
        P_MESSAGE => V_MESSAGE
    );

    DBMS_OUTPUT.PUT_LINE(V_MESSAGE);

    SELECT COUNT(*)
    INTO V_ASSIGNMENT_COUNT
    FROM REQUEST_DONATION
    WHERE REQUEST_ID = V_REQUEST_ID
      AND DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE('Assignments before rollback: ' || V_ASSIGNMENT_COUNT);

    ROLLBACK;

    SELECT COUNT(*)
    INTO V_ASSIGNMENT_COUNT
    FROM REQUEST_DONATION
    WHERE REQUEST_ID = V_REQUEST_ID
      AND DONATION_ID = V_DONATION_ID;

    DBMS_OUTPUT.PUT_LINE('Assignments after rollback: ' || V_ASSIGNMENT_COUNT);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE(
            'Test needs an approved request and an eligible unassigned donation.'
        );
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
