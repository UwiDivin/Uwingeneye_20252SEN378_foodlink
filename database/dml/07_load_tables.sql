-- FoodLink Rwanda - Phase IV: load cleaned data into operational tables
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
-- Input: FOODLINK_CLEAN (expected 610 unique rows)
-- Run in the FoodLink PDB using SQL Developer: F5 (Run Script).

SET SERVEROUTPUT ON;

-- 1. DONOR (parent table)
MERGE INTO DONOR d
USING (
    SELECT DISTINCT Donor_ID, Donor_Name, Donor_Type, Donor_Email, Donor_Phone
    FROM FOODLINK_CLEAN
) s
ON (d.Donor_ID = s.Donor_ID)
WHEN NOT MATCHED THEN
    INSERT (Donor_ID, Donor_Name, Donor_Type, Donor_Email, Donor_Phone)
    VALUES (s.Donor_ID, s.Donor_Name, s.Donor_Type, s.Donor_Email, s.Donor_Phone);

-- 2. COMMUNITY_ORGANIZATION (parent table)
MERGE INTO COMMUNITY_ORGANIZATION o
USING (
    SELECT DISTINCT Org_ID, Org_Name, Org_Type, Org_Contact_Person, Org_Phone
    FROM FOODLINK_CLEAN
) s
ON (o.Org_ID = s.Org_ID)
WHEN NOT MATCHED THEN
    INSERT (Org_ID, Org_Name, Org_Type, Contact_Person, Org_Phone)
    VALUES (s.Org_ID, s.Org_Name, s.Org_Type, s.Org_Contact_Person, s.Org_Phone);

-- 3. ADMINISTRATOR (parent table)
MERGE INTO ADMINISTRATOR a
USING (
    SELECT DISTINCT Admin_ID, Admin_Name, Admin_Email
    FROM FOODLINK_CLEAN
) s
ON (a.Admin_ID = s.Admin_ID)
WHEN NOT MATCHED THEN
    INSERT (Admin_ID, Admin_Name, Admin_Email)
    VALUES (s.Admin_ID, s.Admin_Name, s.Admin_Email);

-- 4. FOOD_CATEGORY (parent table for FOOD_ITEM)
MERGE INTO FOOD_CATEGORY c
USING (
    SELECT DISTINCT Food_Category AS Category_Name
    FROM FOODLINK_CLEAN
) s
ON (c.Category_Name = s.Category_Name)
WHEN NOT MATCHED THEN
    INSERT (Category_Name)
    VALUES (s.Category_Name);

-- 5. FOOD_ITEM (child of FOOD_CATEGORY)
MERGE INTO FOOD_ITEM i
USING (
    SELECT DISTINCT
           f.Food_Item AS Food_Item_Name,
           c.Category_ID
    FROM FOODLINK_CLEAN f
    JOIN FOOD_CATEGORY c
      ON c.Category_Name = f.Food_Category
) s
ON (i.Food_Item_Name = s.Food_Item_Name)
WHEN NOT MATCHED THEN
    INSERT (Food_Item_Name, Category_ID)
    VALUES (s.Food_Item_Name, s.Category_ID);

-- 6. DONATION (child of DONOR and FOOD_ITEM)
MERGE INTO DONATION d
USING (
    SELECT DISTINCT
           f.Donation_ID,
           f.Donor_ID,
           i.Food_Item_ID,
           f.Quantity,
           f.Unit,
           f.Expiry_Date,
           f.Availability_Status,
           f.Record_Status
    FROM FOODLINK_CLEAN f
    JOIN FOOD_ITEM i
      ON i.Food_Item_Name = f.Food_Item
) s
ON (d.Donation_ID = s.Donation_ID)
WHEN NOT MATCHED THEN
    INSERT (
        Donation_ID, Donor_ID, Food_Item_ID, Quantity, Unit,
        Expiry_Date, Availability_Status, Record_Status
    )
    VALUES (
        s.Donation_ID, s.Donor_ID, s.Food_Item_ID, s.Quantity, s.Unit,
        s.Expiry_Date, s.Availability_Status, s.Record_Status
    );

-- 7. FOOD_REQUEST (child of COMMUNITY_ORGANIZATION and ADMINISTRATOR)
MERGE INTO FOOD_REQUEST r
USING (
    SELECT DISTINCT
           Request_ID, Org_ID, Admin_ID, Request_Date, Request_Status,
           Decision_Date, Rejection_Reason, Feedback_Message
    FROM FOODLINK_CLEAN
) s
ON (r.Request_ID = s.Request_ID)
WHEN NOT MATCHED THEN
    INSERT (
        Request_ID, Org_ID, Admin_ID, Request_Date, Request_Status,
        Decision_Date, Rejection_Reason, Feedback_Message
    )
    VALUES (
        s.Request_ID, s.Org_ID, s.Admin_ID, s.Request_Date, s.Request_Status,
        s.Decision_Date, s.Rejection_Reason, s.Feedback_Message
    );

-- 8. REQUEST_DONATION (junction table)
MERGE INTO REQUEST_DONATION rd
USING (
    SELECT DISTINCT
           Request_ID, Donation_ID, Pickup_Date,
           NVL(Collection_Status, 'Not Collected') AS Collection_Status
    FROM FOODLINK_CLEAN
) s
ON (rd.Request_ID = s.Request_ID AND rd.Donation_ID = s.Donation_ID)
WHEN NOT MATCHED THEN
    INSERT (Request_ID, Donation_ID, Pickup_Date, Collection_Status)
    VALUES (s.Request_ID, s.Donation_ID, s.Pickup_Date, s.Collection_Status);

COMMIT;

-- Loading summary
SELECT 'DONOR' AS table_name, COUNT(*) AS rows_loaded FROM DONOR
UNION ALL SELECT 'COMMUNITY_ORGANIZATION', COUNT(*) FROM COMMUNITY_ORGANIZATION
UNION ALL SELECT 'ADMINISTRATOR', COUNT(*) FROM ADMINISTRATOR
UNION ALL SELECT 'FOOD_CATEGORY', COUNT(*) FROM FOOD_CATEGORY
UNION ALL SELECT 'FOOD_ITEM', COUNT(*) FROM FOOD_ITEM
UNION ALL SELECT 'DONATION', COUNT(*) FROM DONATION
UNION ALL SELECT 'FOOD_REQUEST', COUNT(*) FROM FOOD_REQUEST
UNION ALL SELECT 'REQUEST_DONATION', COUNT(*) FROM REQUEST_DONATION;

-- Expected from this cleaned dataset: 40 donors, 24 organizations, 5 admins,
-- 8 categories, 28 food items, 610 donations, 610 requests, 610 request-donation links.
-- Note: the current operational table definitions do not contain donor/org address,
-- district, or email columns (except ADMINISTRATOR email), so those CSV fields
-- remain in FOODLINK_CLEAN and are not inserted into the operational tables.