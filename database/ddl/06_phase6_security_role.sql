/*
  Name: Uwingeneye Divin
  Student ID: 20252SEN378
  Group: I
  Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
  Phase VI: Least-privilege security role

  Run as a database administrator or schema owner with CREATE ROLE
  and GRANT privileges. Grant FOODLINK_APP_ROLE to the intended app user
  separately after that account has been created.
*/

CREATE ROLE FOODLINK_APP_ROLE;

-- The application can use approved PL/SQL operations.
GRANT EXECUTE ON PR_REGISTER_DONATION TO FOODLINK_APP_ROLE;
GRANT EXECUTE ON PR_REVIEW_REQUEST TO FOODLINK_APP_ROLE;
GRANT EXECUTE ON PR_ASSIGN_DONATION TO FOODLINK_APP_ROLE;

-- The application can look up information through approved functions.
GRANT EXECUTE ON FN_AVAILABLE_QUANTITY TO FOODLINK_APP_ROLE;
GRANT EXECUTE ON FN_REQUEST_TOTAL TO FOODLINK_APP_ROLE;
GRANT EXECUTE ON FN_REQUEST_STATUS TO FOODLINK_APP_ROLE;

-- Do not grant direct INSERT, UPDATE or DELETE on the operational tables.
-- Example, after creating the application account:
-- GRANT FOODLINK_APP_ROLE TO FOODLINK_APP_USER;
