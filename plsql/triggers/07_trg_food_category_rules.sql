/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Simple DML restriction and audit triggers for FOOD_CATEGORY
*/

CREATE OR REPLACE TRIGGER TRG_FOOD_CATEGORY_BLOCK_DML
BEFORE INSERT OR UPDATE OR DELETE ON FOOD_CATEGORY
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
        IF INSERTING THEN
            PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'INSERT', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF UPDATING THEN
            PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'UPDATE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF DELETING THEN
            PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'DELETE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20094,
            'Changes to FOOD_CATEGORY are blocked today. DML is allowed only on weekends that are not public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_FOOD_CATEGORY_AUDIT_OK
AFTER INSERT OR UPDATE OR DELETE ON FOOD_CATEGORY
BEGIN
    IF INSERTING THEN
        PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'INSERT', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF UPDATING THEN
        PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'UPDATE', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF DELETING THEN
        PR_LOG_DML_ATTEMPT('FOOD_CATEGORY', 'DELETE', 'ALLOWED',
            'The DML statement completed successfully.');
    END IF;
END;
/
