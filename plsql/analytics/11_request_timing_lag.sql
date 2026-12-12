-- Student: Uwingeneye Divin
-- Student ID: 20252SEN378
-- Group: I
-- Project: FoodLink Rwanda – Food Waste Reduction and Redistribution Management System
-- File: 11_request_timing_lag.sql
-- Business question: How much time passes between requests from the same organization?

SELECT
    R.ORG_ID,
    O.ORG_NAME,
    R.REQUEST_ID,
    R.REQUEST_DATE,
    LAG(R.REQUEST_DATE) OVER (
        PARTITION BY R.ORG_ID
        ORDER BY R.REQUEST_DATE, R.REQUEST_ID
    ) AS PREVIOUS_REQUEST_DATE,
    R.REQUEST_DATE - LAG(R.REQUEST_DATE) OVER (
        PARTITION BY R.ORG_ID
        ORDER BY R.REQUEST_DATE, R.REQUEST_ID
    ) AS DAYS_SINCE_PREVIOUS_REQUEST
FROM FOOD_REQUEST R
JOIN COMMUNITY_ORGANIZATION O
  ON O.ORG_ID = R.ORG_ID
ORDER BY R.ORG_ID, R.REQUEST_DATE, R.REQUEST_ID;
