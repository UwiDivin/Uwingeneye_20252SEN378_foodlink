/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Simple DML restriction and audit triggers for DONOR
*/

CREATE OR REPLACE TRIGGER TRG_DONOR_BLOCK_DML
BEFORE INSERT OR UPDATE OR DELETE ON DONOR
BEGIN
    IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
        IF INSERTING THEN
            PR_LOG_DML_ATTEMPT('DONOR', 'INSERT', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF UPDATING THEN
            PR_LOG_DML_ATTEMPT('DONOR', 'UPDATE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        ELSIF DELETING THEN
            PR_LOG_DML_ATTEMPT('DONOR', 'DELETE', 'DENIED',
                'DML blocked: weekday or public holiday.');
        END IF;

        RAISE_APPLICATION_ERROR(
            -20094,
            'Changes to DONOR are blocked today. DML is allowed only on weekends that are not public holidays.'
        );
    END IF;
END;
/

CREATE OR REPLACE TRIGGER TRG_DONOR_AUDIT_OK
AFTER INSERT OR UPDATE OR DELETE ON DONOR
BEGIN
    IF INSERTING THEN
        PR_LOG_DML_ATTEMPT('DONOR', 'INSERT', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF UPDATING THEN
        PR_LOG_DML_ATTEMPT('DONOR', 'UPDATE', 'ALLOWED',
            'The DML statement completed successfully.');
    ELSIF DELETING THEN
        PR_LOG_DML_ATTEMPT('DONOR', 'DELETE', 'ALLOWED',
            'The DML statement completed successfully.');
    END IF;
END;
/
