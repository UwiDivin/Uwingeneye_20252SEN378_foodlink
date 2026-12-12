-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 02_fn_request_total.sql
-- Purpose: Calculate the total quantity of donations linked to a food request.

CREATE OR REPLACE FUNCTION FN_REQUEST_TOTAL (
    P_REQUEST_ID IN FOOD_REQUEST.REQUEST_ID%TYPE
)
RETURN NUMBER
AS
    V_TOTAL_QUANTITY NUMBER;
BEGIN
    SELECT NVL(SUM(D.QUANTITY), 0)
    INTO V_TOTAL_QUANTITY
    FROM REQUEST_DONATION RD
    JOIN DONATION D
      ON D.DONATION_ID = RD.DONATION_ID
    WHERE RD.REQUEST_ID = P_REQUEST_ID;

    RETURN V_TOTAL_QUANTITY;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20041, 'Could not calculate the request total.'
        );
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20042, 'Request total calculation failed: ' || SQLERRM
        );
END FN_REQUEST_TOTAL;
/
