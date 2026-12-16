-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
-- Purpose: Update the collection progress of an existing donation allocation.

CREATE OR REPLACE PROCEDURE PR_UPDATE_COLLECTION_STATUS (
    P_REQUEST_ID IN REQUEST_DONATION.REQUEST_ID%TYPE,
    P_DONATION_ID IN REQUEST_DONATION.DONATION_ID%TYPE,
    P_COLLECTION_STATUS IN REQUEST_DONATION.COLLECTION_STATUS%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
BEGIN
    IF P_COLLECTION_STATUS NOT IN
       ('Scheduled', 'Collected', 'Not Collected') THEN
        RAISE_APPLICATION_ERROR(-20041, 'Invalid collection status.');
    END IF;

    UPDATE REQUEST_DONATION
    SET COLLECTION_STATUS = P_COLLECTION_STATUS
    WHERE REQUEST_ID = P_REQUEST_ID
      AND DONATION_ID = P_DONATION_ID;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20042, 'Allocation was not found.');
    END IF;

    P_MESSAGE := 'Collection status updated successfully.';
EXCEPTION
    WHEN OTHERS THEN
        P_MESSAGE := 'Collection status update failed: ' || SQLERRM;
        RAISE;
END PR_UPDATE_COLLECTION_STATUS;
/
