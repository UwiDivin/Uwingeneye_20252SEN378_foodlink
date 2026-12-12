-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 01_pr_register_donation.sql
-- Purpose: Register a new food donation.

CREATE OR REPLACE PROCEDURE PR_REGISTER_DONATION (
    P_DONATION_ID IN DONATION.DONATION_ID%TYPE,
    P_DONOR_ID     IN DONATION.DONOR_ID%TYPE,
    P_FOOD_ITEM_ID IN DONATION.FOOD_ITEM_ID%TYPE,
    P_QUANTITY     IN DONATION.QUANTITY%TYPE,
    P_UNIT         IN DONATION.UNIT%TYPE,
    P_EXPIRY_DATE  IN DONATION.EXPIRY_DATE%TYPE,
    P_MESSAGE      OUT VARCHAR2
)
AS
    V_DONOR_ID DONOR.DONOR_ID%TYPE;
    V_ITEM_ID  FOOD_ITEM.FOOD_ITEM_ID%TYPE;
BEGIN
    -- Check that the quantity is valid.
    IF P_QUANTITY IS NULL OR P_QUANTITY <= 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Quantity must be greater than zero.');
    END IF;

    -- Check that the donor exists.
    SELECT DONOR_ID
    INTO V_DONOR_ID
    FROM DONOR
    WHERE DONOR_ID = P_DONOR_ID;

    -- Check that the food item exists.
    SELECT FOOD_ITEM_ID
    INTO V_ITEM_ID
    FROM FOOD_ITEM
    WHERE FOOD_ITEM_ID = P_FOOD_ITEM_ID;

    -- Save the donation.
    INSERT INTO DONATION (
        DONATION_ID,
        DONOR_ID,
        FOOD_ITEM_ID,
        QUANTITY,
        UNIT,
        EXPIRY_DATE
    )
    VALUES (
        P_DONATION_ID,
        V_DONOR_ID,
        V_ITEM_ID,
        P_QUANTITY,
        NVL(P_UNIT, 'kg'),
        P_EXPIRY_DATE
    );

    P_MESSAGE := 'Donation registered successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_MESSAGE := 'The donor or food item was not found.';
        RAISE_APPLICATION_ERROR(-20002, P_MESSAGE);

    WHEN DUP_VAL_ON_INDEX THEN
        P_MESSAGE := 'This donation ID already exists.';
        RAISE_APPLICATION_ERROR(-20003, P_MESSAGE);

    WHEN VALUE_ERROR THEN
        P_MESSAGE := 'One of the values is not in the correct format or size.';
        RAISE_APPLICATION_ERROR(-20004, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Donation could not be registered: ' || SQLERRM;
        RAISE;
END PR_REGISTER_DONATION;
/
