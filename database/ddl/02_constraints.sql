-- FoodLink Rwanda - Phase IV: constraint verification
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
-- All PK, FK, UNIQUE and CHECK constraints are declared inline in 01_create_tables.sql.
-- This script verifies that Oracle has them enabled and validated.

SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE, STATUS, VALIDATED
FROM USER_CONSTRAINTS
WHERE TABLE_NAME IN (
  'DONOR','COMMUNITY_ORGANIZATION','ADMINISTRATOR','FOOD_CATEGORY',
  'FOOD_ITEM','DONATION','FOOD_REQUEST','REQUEST_DONATION'
)
ORDER BY TABLE_NAME, CONSTRAINT_TYPE, CONSTRAINT_NAME;
