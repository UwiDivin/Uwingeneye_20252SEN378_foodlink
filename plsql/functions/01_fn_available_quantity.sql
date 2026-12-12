-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 01_fn_available_quantity.sql
-- Purpose: Calculate available quantity for one food item.

CREATE OR REPLACE FUNCTION FN_AVAILABLE_QUANTITY (
    P_FOOD_ITEM_ID IN FOOD_ITEM.FOOD_ITEM_ID%TYPE
)
RETURN NUMBER
AS
    V_TOTAL_QUANTITY NUMBER;
BEGIN
    SELECT NVL(SUM(QUANTITY), 0)
    INTO V_TOTAL_QUANTITY
    FROM DONATION
    WHERE FOOD_ITEM_ID = P_FOOD_ITEM_ID
      AND AVAILABILITY_STATUS = 'Available'
      AND RECORD_STATUS = 'Active'
      AND (EXPIRY_DATE IS NULL OR EXPIRY_DATE >= SYSDATE);

    RETURN V_TOTAL_QUANTITY;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20031, 'Could not calculate the available quantity.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20032, 'Available quantity calculation failed: ' || SQLERRM
        );
END FN_AVAILABLE_QUANTITY;
/
