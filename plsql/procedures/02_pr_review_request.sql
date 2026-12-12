-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 02_pr_review_request.sql
-- Purpose: Allow an administrator to approve or reject a food request.

CREATE OR REPLACE PROCEDURE PR_REVIEW_REQUEST (
    P_REQUEST_ID IN FOOD_REQUEST.REQUEST_ID%TYPE,
    P_ADMIN_ID IN FOOD_REQUEST.ADMIN_ID%TYPE,
    P_REQUEST_STATUS IN FOOD_REQUEST.REQUEST_STATUS%TYPE,
    P_FEEDBACK IN OUT FOOD_REQUEST.FEEDBACK_MESSAGE%TYPE,
    P_REJECTION_REASON IN FOOD_REQUEST.REJECTION_REASON%TYPE,
    P_MESSAGE OUT VARCHAR2
)
AS
    V_REQUEST_STATUS FOOD_REQUEST.REQUEST_STATUS%TYPE;
    V_ADMIN_ID ADMINISTRATOR.ADMIN_ID%TYPE;
BEGIN
    -- Only approval or rejection is allowed.
    IF P_REQUEST_STATUS NOT IN ('Approved', 'Rejected') THEN
        RAISE_APPLICATION_ERROR(-20011, 'Choose Approved or Rejected.');
    END IF;

    -- A rejected request must have a reason.
    IF P_REQUEST_STATUS = 'Rejected'
       AND TRIM(P_REJECTION_REASON) IS NULL THEN
        RAISE_APPLICATION_ERROR(-20012, 'Give a reason for rejecting the request.');
    END IF;

    -- Check that the administrator exists.
    SELECT ADMIN_ID
    INTO V_ADMIN_ID
    FROM ADMINISTRATOR
    WHERE ADMIN_ID = P_ADMIN_ID;

    -- Check that the request exists and is still pending.
    SELECT REQUEST_STATUS
    INTO V_REQUEST_STATUS
    FROM FOOD_REQUEST
    WHERE REQUEST_ID = P_REQUEST_ID
    FOR UPDATE;

    IF V_REQUEST_STATUS <> 'Pending' THEN
        RAISE_APPLICATION_ERROR(-20013, 'Only pending requests can be reviewed.');
    END IF;

    -- Remove extra spaces from the feedback before saving it.
    P_FEEDBACK := TRIM(P_FEEDBACK);

    -- Save the administrator's decision and feedback.
    UPDATE FOOD_REQUEST
    SET REQUEST_STATUS = P_REQUEST_STATUS,
        ADMIN_ID = V_ADMIN_ID,
        DECISION_DATE = SYSDATE,
        REJECTION_REASON =
            CASE WHEN P_REQUEST_STATUS = 'Rejected'
                 THEN TRIM(P_REJECTION_REASON)
                 ELSE NULL
            END,
        FEEDBACK_MESSAGE = P_FEEDBACK
    WHERE REQUEST_ID = P_REQUEST_ID;

    P_MESSAGE := 'Request reviewed successfully.';

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        P_MESSAGE := 'The request or administrator was not found.';
        RAISE_APPLICATION_ERROR(-20014, P_MESSAGE);

    WHEN VALUE_ERROR THEN
        P_MESSAGE := 'One of the values is not in the correct format or size.';
        RAISE_APPLICATION_ERROR(-20015, P_MESSAGE);

    WHEN OTHERS THEN
        P_MESSAGE := 'Request could not be reviewed: ' || SQLERRM;
        RAISE;
END PR_REVIEW_REQUEST;
/
