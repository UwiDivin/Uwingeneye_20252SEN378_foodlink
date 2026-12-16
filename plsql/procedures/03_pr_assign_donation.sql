-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 03_pr_assign_donation.sql
-- Purpose: Assign an available donation to an approved community food request.

CREATE OR REPLACE PROCEDURE PR_ASSIGN_DONATION (
    P_REQUEST_ID IN REQUEST_DONATION.REQUEST_ID%TYPE,
    P_DONATION_ID IN REQUEST_DONATION.DONATION_ID%TYPE,
    P_PICKUP_DATE IN REQUEST_DONATION.PICKUP_DATE%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
    V_REQUEST_STATUS FOOD_REQUEST.REQUEST_STATUS%TYPE;
    V_AVAILABILITY_STATUS DONATION.AVAILABILITY_STATUS%TYPE;
    V_RECORD_STATUS DONATION.RECORD_STATUS%TYPE;
    V_EXPIRY_DATE DONATION.EXPIRY_DATE%TYPE;
    V_EXISTING_ASSIGNMENTS NUMBER;
BEGIN
    -- Check that the request exists and is approved.
    SELECT REQUEST_STATUS
    INTO V_REQUEST_STATUS
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = P_REQUEST_ID;

    IF V_REQUEST_STATUS <> 'Approved' THEN
        RAISE_APPLICATION_ERROR(
            -20021, 'Only approved requests can receive donations.'
        );
    END IF;

    -- Check that the donation exists and get its current details.
    SELECT AVAILABILITY_STATUS, RECORD_STATUS, EXPIRY_DATE
    INTO V_AVAILABILITY_STATUS, V_RECORD_STATUS, V_EXPIRY_DATE
    FROM DONATION
    WHERE DONATION_ID = P_DONATION_ID
    FOR UPDATE;

    IF V_AVAILABILITY_STATUS <> 'Available'
       OR V_RECORD_STATUS <> 'Active' THEN
        RAISE_APPLICATION_ERROR(
            -20022, 'The donation is not available for assignment.'
        );
    END IF;

    IF V_EXPIRY_DATE IS NOT NULL AND V_EXPIRY_DATE < SYSDATE THEN
        RAISE_APPLICATION_ERROR(
            -20023, 'The donation has already expired.'
        );
    END IF;

    -- A donation can be assigned to only one request at a time.
    SELECT COUNT(*)
    INTO V_EXISTING_ASSIGNMENTS
    FROM REQUEST_DONATION
    WHERE DONATION_ID = P_DONATION_ID;

    IF V_EXISTING_ASSIGNMENTS > 0 THEN
        RAISE_APPLICATION_ERROR(
            -20027, 'This donation has already been assigned.'
        );
    END IF;

    -- Add the donation to the approved request.
    INSERT INTO REQUEST_DONATION (
        REQUEST_ID,
        DONATION_ID,
        PICKUP_DATE,
        COLLECTION_STATUS
    )
    VALUES (
        P_REQUEST_ID,
        P_DONATION_ID,
        P_PICKUP_DATE,
        'Scheduled'
    );

    P_MESSAGE := 'Donation assigned to the request successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_MESSAGE := 'The request or donation was not found.';
        RAISE_APPLICATION_ERROR(-20024, P_MESSAGE);

    WHEN DUP_VAL_ON_INDEX THEN
        P_MESSAGE := 'This donation is already assigned to this request.';
        RAISE_APPLICATION_ERROR(-20025, P_MESSAGE);

    WHEN VALUE_ERROR THEN
        P_MESSAGE := 'One of the supplied values is not valid.';
        RAISE_APPLICATION_ERROR(-20026, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Donation assignment failed: ' || SQLERRM;
        RAISE;
END PR_ASSIGN_DONATION;
/
