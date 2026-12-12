/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Test denied holiday actions and allowed weekend actions
*/

SET SERVEROUTPUT ON;

DECLARE
    V_TEST_ID VARCHAR2(10) := 'T' || TO_CHAR(SYSTIMESTAMP, 'FF6');
    V_HOLIDAY_EXISTS NUMBER;
    V_CREATED_HOLIDAY NUMBER := 0;
    V_START_TIME TIMESTAMP := SYSTIMESTAMP;
    V_DENIED_COUNT NUMBER;
BEGIN
    -- Add today's date as a temporary holiday to test the denial rule.
    SELECT COUNT(*)
    INTO V_HOLIDAY_EXISTS
    FROM HOLIDAYS
    WHERE TRUNC(Holiday_Date) = TRUNC(SYSDATE);

    IF V_HOLIDAY_EXISTS = 0 THEN
        INSERT INTO HOLIDAYS (Holiday_Name, Holiday_Date)
        VALUES ('PHASE VI TEST HOLIDAY', TRUNC(SYSDATE));

        V_CREATED_HOLIDAY := 1;
        COMMIT;
    END IF;

    -- INSERT must be denied and recorded.
    BEGIN
        INSERT INTO DONOR (Donor_ID, Donor_Name, Donor_Type)
        VALUES (V_TEST_ID, 'Phase VI Test Donor', 'Individual');
        DBMS_OUTPUT.PUT_LINE('ERROR: INSERT was not blocked.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('INSERT result: ' || SQLERRM);
    END;

    -- UPDATE must be denied and recorded.
    BEGIN
        UPDATE DONOR
        SET Donor_Name = Donor_Name
        WHERE ROWNUM = 1;
        DBMS_OUTPUT.PUT_LINE('ERROR: UPDATE was not blocked.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('UPDATE result: ' || SQLERRM);
    END;

    -- DELETE must be denied and recorded.
    BEGIN
        DELETE FROM DONOR
        WHERE Donor_ID = V_TEST_ID;
        DBMS_OUTPUT.PUT_LINE('ERROR: DELETE was not blocked.');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('DELETE result: ' || SQLERRM);
    END;

    IF V_CREATED_HOLIDAY = 1 THEN
        DELETE FROM HOLIDAYS
        WHERE Holiday_Name = 'PHASE VI TEST HOLIDAY'
          AND TRUNC(Holiday_Date) = TRUNC(SYSDATE);
        COMMIT;
    END IF;

    SELECT COUNT(*)
    INTO V_DENIED_COUNT
    FROM AUDIT_LOG
    WHERE Table_Name = 'DONOR'
      AND Result = 'DENIED'
      AND Attempt_Timestamp >= V_START_TIME;

    DBMS_OUTPUT.PUT_LINE('Denied attempts recorded: ' || V_DENIED_COUNT);

    -- On a non-holiday weekend, INSERT and DELETE should be allowed.
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'N' THEN
        INSERT INTO DONOR (Donor_ID, Donor_Name, Donor_Type)
        VALUES (V_TEST_ID, 'Phase VI Weekend Test', 'Individual');

        DELETE FROM DONOR
        WHERE Donor_ID = V_TEST_ID;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Weekend INSERT and DELETE were allowed and audited.');
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'Weekend allowed-action test skipped: today is a weekday or public holiday.'
        );
    END IF;
END;
/

-- Review the attempts made by this test.
SELECT
    Database_User,
    Table_Name,
    Operation,
    Result,
    Details
FROM AUDIT_LOG
WHERE Attempt_Timestamp >= SYSTIMESTAMP - INTERVAL '10' MINUTE
ORDER BY Audit_ID;
