/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Autonomous audit logging procedure
*/

CREATE OR REPLACE PROCEDURE PR_LOG_DML_ATTEMPT (
    P_TABLE_NAME IN AUDIT_LOG.TABLE_NAME%TYPE,
    P_OPERATION IN AUDIT_LOG.OPERATION%TYPE,
    P_RESULT IN AUDIT_LOG.RESULT%TYPE,
    P_DETAILS IN AUDIT_LOG.DETAILS%TYPE DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AUDIT_LOG (
        Database_User,
        Attempt_Timestamp,
        Table_Name,
        Operation,
        Result,
        Details
    )
    VALUES (
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        SYSTIMESTAMP,
        UPPER(P_TABLE_NAME),
        UPPER(P_OPERATION),
        UPPER(P_RESULT),
        P_DETAILS
    );

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE_APPLICATION_ERROR(
            -20090,
            'Audit logging failed: ' || SQLERRM
        );
END;
/
