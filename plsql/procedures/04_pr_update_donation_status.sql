-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
-- Purpose: Update donation availability and record status through a controlled PL/SQL operation.

CREATE OR REPLACE PROCEDURE PR_UPDATE_DONATION_STATUS (
    P_DONATION_ID IN DONATION.DONATION_ID%TYPE,
    P_AVAILABILITY_STATUS IN DONATION.AVAILABILITY_STATUS%TYPE,
    P_RECORD_STATUS IN DONATION.RECORD_STATUS%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
BEGIN
    IF P_AVAILABILITY_STATUS NOT IN
       ('Available', 'Collected', 'Expired', 'Unavailable') THEN
        RAISE_APPLICATION_ERROR(-20031, 'Invalid donation availability status.');
    END IF;

    IF P_RECORD_STATUS NOT IN
       ('Active', 'Archived', 'Deactivated') THEN
        RAISE_APPLICATION_ERROR(-20032, 'Invalid donation record status.');
    END IF;

    UPDATE DONATION
    SET AVAILABILITY_STATUS = P_AVAILABILITY_STATUS,
        RECORD_STATUS = P_RECORD_STATUS
    WHERE DONATION_ID = P_DONATION_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20033, 'Donation was not found.');
    END IF;

    P_MESSAGE := 'Donation status updated successfully.';
EXCEPTION
    WHEN OTHERS THEN
        P_MESSAGE := 'Donation status update failed: ' || SQLERRM;
        RAISE;
END PR_UPDATE_DONATION_STATUS;
/
