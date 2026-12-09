-- FoodLink Rwanda - Phase IV: referential action tests
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System

SET SERVEROUTPUT ON;

DECLARE
    v_id       VARCHAR2(6);
    v_donor    DONOR.Donor_ID%TYPE;
    v_item     FOOD_ITEM.Food_Item_ID%TYPE;
    v_org      COMMUNITY_ORGANIZATION.Org_ID%TYPE;
    v_admin    ADMINISTRATOR.Admin_ID%TYPE;
    v_admin_check FOOD_REQUEST.Admin_ID%TYPE;
    v_count    NUMBER;
BEGIN
    SAVEPOINT test_start;

    v_id := 'T' || TO_CHAR(SYSTIMESTAMP, 'FF5');

    SELECT MIN(Donor_ID) INTO v_donor FROM DONOR;
    SELECT MIN(Food_Item_ID) INTO v_item FROM FOOD_ITEM;
    SELECT MIN(Org_ID) INTO v_org FROM COMMUNITY_ORGANIZATION;
    SELECT MIN(Admin_ID) INTO v_admin FROM ADMINISTRATOR;

    INSERT INTO DONATION
        (Donation_ID, Donor_ID, Food_Item_ID, Quantity, Unit)
    VALUES
        ('D' || SUBSTR(v_id, 2), v_donor, v_item, 10, 'kg');

    INSERT INTO FOOD_REQUEST
        (Request_ID, Org_ID, Admin_ID, Request_Date)
    VALUES
        ('R' || SUBSTR(v_id, 2), v_org, v_admin, SYSDATE);

    INSERT INTO REQUEST_DONATION
        (Request_ID, Donation_ID)
    VALUES
        ('R' || SUBSTR(v_id, 2), 'D' || SUBSTR(v_id, 2));

    -- NO ACTION: donor cannot be deleted while donation references it.
    BEGIN
        DELETE FROM DONOR WHERE Donor_ID = v_donor;
        RAISE_APPLICATION_ERROR(-20001, 'NO ACTION test failed.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -2292 THEN
                DBMS_OUTPUT.PUT_LINE('PASSED: NO ACTION prevented deletion.');
            ELSE
                RAISE;
            END IF;
    END;

    -- SET NULL: deleting the administrator clears FOOD_REQUEST.Admin_ID.
    DELETE FROM ADMINISTRATOR WHERE Admin_ID = v_admin;

    SELECT Admin_ID INTO v_admin_check
    FROM FOOD_REQUEST
    WHERE Request_ID = 'R' || SUBSTR(v_id, 2);

    IF v_admin_check IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('PASSED: SET NULL worked.');
    ELSE
        RAISE_APPLICATION_ERROR(-20002, 'SET NULL test failed.');
    END IF;

    -- CASCADE: deleting the request removes its junction-table row.
    DELETE FROM FOOD_REQUEST
    WHERE Request_ID = 'R' || SUBSTR(v_id, 2);

    SELECT COUNT(*) INTO v_count
    FROM REQUEST_DONATION
    WHERE Request_ID = 'R' || SUBSTR(v_id, 2);

    IF v_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('PASSED: CASCADE deleted the child record.');
    ELSE
        RAISE_APPLICATION_ERROR(-20003, 'CASCADE test failed.');
    END IF;

    ROLLBACK TO test_start;
    DBMS_OUTPUT.PUT_LINE('Test records rolled back.');
END;
/
