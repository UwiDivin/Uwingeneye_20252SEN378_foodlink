-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 10_donation_ranking.sql
-- Business question: Which donations have the largest quantities for each donor?

SELECT
    D.DONOR_ID,
    DR.DONOR_NAME,
    D.DONATION_ID,
    FI.FOOD_ITEM_NAME,
    D.QUANTITY,
    D.UNIT,
    RANK() OVER (
        PARTITION BY D.DONOR_ID
        ORDER BY D.QUANTITY DESC
    ) AS DONATION_RANK
FROM DONATION D
JOIN DONOR DR
  ON DR.DONOR_ID = D.DONOR_ID
JOIN FOOD_ITEM FI
  ON FI.FOOD_ITEM_ID = D.FOOD_ITEM_ID
ORDER BY D.DONOR_ID, DONATION_RANK, D.DONATION_ID;
