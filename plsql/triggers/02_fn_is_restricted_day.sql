/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Weekday and public-holiday check
*/

CREATE OR REPLACE FUNCTION FN_IS_RESTRICTED_DAY (
    P_CHECK_DATE IN DATE DEFAULT TRUNC(SYSDATE)
)
RETURN VARCHAR2
IS
    V_DAY_NAME VARCHAR2(3);
    V_HOLIDAY_COUNT NUMBER;
BEGIN
    IF P_CHECK_DATE IS NULL THEN
        RAISE_APPLICATION_ERROR(-20091, 'A date is required.');
    END IF;

    V_DAY_NAME := UPPER(
        TO_CHAR(P_CHECK_DATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH')
    );

    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(Holiday_Date) = TRUNC(P_CHECK_DATE);

    IF V_DAY_NAME IN ('MON','TUE','WED','THU','FRI')
       OR V_HOLIDAY_COUNT > 0 THEN
        RETURN 'Y';
    END IF;

    RETURN 'N';
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20092,
            'Could not check the business-day rule: ' || SQLERRM
        );
END;
/
