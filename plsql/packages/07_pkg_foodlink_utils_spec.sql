-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 07_pkg_foodlink_utils_spec.sql
-- Purpose: Declare shared status values used by FoodLink PL/SQL code.

CREATE OR REPLACE PACKAGE PKG_FOODLINK_UTILS AS
    -- Shared request status values.
    C_PENDING  CONSTANT VARCHAR2(20) := 'Pending';
    C_APPROVED CONSTANT VARCHAR2(20) := 'Approved';
    C_REJECTED CONSTANT VARCHAR2(20) := 'Rejected';
END PKG_FOODLINK_UTILS;
/
