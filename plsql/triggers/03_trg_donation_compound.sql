/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Compound trigger for DONATION
*/

CREATE OR REPLACE TRIGGER TRG_DONATION_DML_RULE
FOR INSERT OR UPDATE OR DELETE ON DONATION
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        IF FN_IS_RESTRICTED_DAY(TRUNC(SYSDATE)) = 'Y' THEN
            PR_LOG_DML_ATTEMPT(
                'DONATION',
                V_OPERATION,
                'DENIED',
                'DML blocked: changes are not allowed on weekdays or public holidays.'
            );

            RAISE_APPLICATION_ERROR(
                -20093,
                'Donation changes are blocked today. DML is allowed only on weekends that are not public holidays.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PR_LOG_DML_ATTEMPT(
            'DONATION',
            V_OPERATION,
            'ALLOWED',
            'Donation change completed successfully.'
        );
    END AFTER STATEMENT;

END TRG_DONATION_DML_RULE;
/
