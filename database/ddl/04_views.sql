-- FoodLink Rwanda - Phase IV: views
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System

-- 1. Reporting view
CREATE OR REPLACE VIEW vw_donation_report AS
SELECT
    d.Donation_ID,
    dn.Donor_Name,
    fi.Food_Item_Name,
    fc.Category_Name,
    d.Quantity,
    d.Unit,
    d.Availability_Status
FROM DONATION d
JOIN DONOR dn ON d.Donor_ID = dn.Donor_ID
JOIN FOOD_ITEM fi ON d.Food_Item_ID = fi.Food_Item_ID
JOIN FOOD_CATEGORY fc ON fi.Category_ID = fc.Category_ID;

-- 2. Summary view
CREATE OR REPLACE VIEW vw_donation_summary AS
SELECT
    Availability_Status,
    COUNT(*) AS Total_Donations,
    SUM(Quantity) AS Total_Quantity
FROM DONATION
GROUP BY Availability_Status;

-- 3. Protected view
CREATE OR REPLACE VIEW vw_community_requests AS
SELECT
    Request_ID,
    Org_ID,
    Request_Date,
    Request_Status
FROM FOOD_REQUEST
WITH READ ONLY;
