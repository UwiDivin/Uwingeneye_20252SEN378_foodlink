/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Simple DML restriction and audit triggers for REQUEST_DONATION
*/

CREATE OR REPLACE TRIGGER TRG_REQUEST_DONATION_BLOCK_DML
BEFORE INSERT OR UPDATE OR DELETE ON REQUEST_DONATION
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
        IF INSERTING THEN
            PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'INSERT', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF UPDATING THEN
            PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'UPDATE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF DELETING THEN
            PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'DELETE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20094,
            'Changes to REQUEST_DONATION are blocked today. DML is allowed only on weekends that are not public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_REQUEST_DONATION_AUDIT_OK
AFTER INSERT OR UPDATE OR DELETE ON REQUEST_DONATION
BEGIN
    IF INSERTING THEN
        PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'INSERT', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF UPDATING THEN
        PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'UPDATE', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF DELETING THEN
        PR_LOG_DML_ATTEMPT('REQUEST_DONATION', 'DELETE', 'ALLOWED',
            'The DML statement completed successfully.');
    END IF;
END;
/
