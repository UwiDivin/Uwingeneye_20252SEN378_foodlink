-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 08_pkg_foodlink_utils_body.sql
-- Purpose: Add a private helper to check valid request status values.

CREATE OR REPLACE PACKAGE BODY PKG_FOODLINK_UTILS AS

    -- Private helper: only package code can use this procedure.
    PROCEDURE CHECK_REQUEST_STATUS (
        P_STATUS IN FOOD_REQUEST.REQUEST_STATUS%TYPE
    )
    AS
    BEGIN
        IF P_STATUS IS NULL
           OR P_STATUS NOT IN (C_PENDING, C_APPROVED, C_REJECTED) THEN
            RAISE_APPLICATION_ERROR(
                -20061, 'Request status must be Pending, Approved or Rejected.'
            );
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END CHECK_REQUEST_STATUS;

END PKG_FOODLINK_UTILS;
/
