-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 03_fn_request_status.sql
-- Purpose: Return the current status of a food request.

CREATE OR REPLACE FUNCTION FN_REQUEST_STATUS (
    P_REQUEST_ID IN FOOD_REQUEST.REQUEST_ID%TYPE
)
RETURN FOOD_REQUEST.REQUEST_STATUS%TYPE
AS
    V_REQUEST_STATUS FOOD_REQUEST.REQUEST_STATUS%TYPE;
BEGIN
    SELECT REQUEST_STATUS
    INTO V_REQUEST_STATUS
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = P_REQUEST_ID;

    RETURN V_REQUEST_STATUS;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20051, 'No food request was found with that ID.'
        );
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20052, 'The request ID is not in the correct format.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20053, 'Could not get the request status: ' || SQLERRM
        );
END FN_REQUEST_STATUS;
/
