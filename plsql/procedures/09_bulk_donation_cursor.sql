-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 09_bulk_donation_cursor.sql
-- Purpose: Mark expired available donations as Expired using bulk processing.

SET SERVEROUTPUT ON;

DECLARE
    -- Explicit cursor: find donations that have passed their expiry date.
    CURSOR C_EXPIRED_DONATIONS IS
        SELECT DONATION_ID
        FROM DONATION
        WHERE AVAILABILITY_STATUS = 'Available'
          AND RECORD_STATUS = 'Active'
          AND EXPIRY_DATE < SYSDATE;

    -- Collection used by BULK COLLECT and FORALL.
    TYPE T_DONATION_ID_TAB IS TABLE OF DONATION.DONATION_ID%TYPE;
    V_DONATION_IDS T_DONATION_ID_TAB;

    -- Record based on the full DONATION table row.
    V_SAMPLE_DONATION DONATION%ROWTYPE;

    V_TOTAL_UPDATED NUMBER := 0;
BEGIN
    OPEN C_EXPIRED_DONATIONS;

    LOOP
        -- Fetch up to 100 donation IDs in one batch.
        FETCH C_EXPIRED_DONATIONS
        BULK COLLECT INTO V_DONATION_IDS
        LIMIT 100;

        EXIT WHEN V_DONATION_IDS.COUNT = 0;

        -- Update all IDs in the current batch.
        FORALL I IN 1 .. V_DONATION_IDS.COUNT
            UPDATE DONATION
            SET AVAILABILITY_STATUS = 'Expired'
            WHERE DONATION_ID = V_DONATION_IDS(I);

        -- SQL%ROWCOUNT gives the number updated by this batch.
        V_TOTAL_UPDATED := V_TOTAL_UPDATED + SQL%ROWCOUNT;
    END LOOP;

    CLOSE C_EXPIRED_DONATIONS;

    DBMS_OUTPUT.PUT_LINE(
        'Total expired donations updated: ' || V_TOTAL_UPDATED
    );

    -- Use %ROWTYPE to display one updated row, when one exists.
    IF V_TOTAL_UPDATED > 0 THEN
        SELECT *
        INTO V_SAMPLE_DONATION
        FROM DONATION
        WHERE AVAILABILITY_STATUS = 'Expired'
          AND RECORD_STATUS = 'Active'
          AND EXPIRY_DATE < SYSDATE
          AND ROWNUM = 1;

        DBMS_OUTPUT.PUT_LINE(
            'Example donation: ' || V_SAMPLE_DONATION.DONATION_ID
        );
        DBMS_OUTPUT.PUT_LINE(
            'New status: ' || V_SAMPLE_DONATION.AVAILABILITY_STATUS
        );
    END IF;

    -- No COMMIT here. The caller decides to COMMIT or ROLLBACK.

EXCEPTION
    WHEN OTHERS THEN
        IF C_EXPIRED_DONATIONS%ISOPEN THEN
            CLOSE C_EXPIRED_DONATIONS;
        END IF;
        DBMS_OUTPUT.PUT_LINE('Bulk update failed: ' || SQLERRM);
        RAISE;
END;
/
