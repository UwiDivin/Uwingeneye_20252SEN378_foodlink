-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 01_test_fn_available_quantity.sql
-- Purpose: Test the available quantity function using an existing food item.

SET SERVEROUTPUT ON;

DECLARE
    V_FOOD_ITEM_ID FOOD_ITEM.FOOD_ITEM_ID%TYPE;
    V_FOOD_ITEM_NAME FOOD_ITEM.FOOD_ITEM_NAME%TYPE;
    V_TOTAL_QUANTITY NUMBER;
BEGIN
    -- Select one food item already stored in the database.
    SELECT FOOD_ITEM_ID, FOOD_ITEM_NAME
    INTO V_FOOD_ITEM_ID, V_FOOD_ITEM_NAME
    FROM FOOD_ITEM
    WHERE ROWNUM = 1;

    -- Call the function and display its result.
    V_TOTAL_QUANTITY := FN_AVAILABLE_QUANTITY(V_FOOD_ITEM_ID);

    DBMS_OUTPUT.PUT_LINE('Food item: ' || V_FOOD_ITEM_NAME);
    DBMS_OUTPUT.PUT_LINE(
        'Available quantity: ' || V_TOTAL_QUANTITY
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE(
            'Test needs at least one food item in FOOD_ITEM.'
        );
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Test failed: ' || SQLERRM);
END;
/
