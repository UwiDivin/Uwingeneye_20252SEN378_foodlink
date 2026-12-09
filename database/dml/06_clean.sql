-- FoodLink Rwanda - Phase IV: clean staging data
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System
-- Input: FOODLINK_STAGING (650 raw rows)
-- Expected result for this supplied dataset: 610 unique rows after removing 40 exact duplicates.
-- Dates are converted from YYYY-MM-DD text to DATE; Quantity is converted to NUMBER.
-- Original FOODLINK_STAGING is preserved.

SET SERVEROUTPUT ON;

-- Recreate the cleaned table safely.
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE FOODLINK_CLEAN PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN RAISE; END IF;
END;
/

CREATE TABLE FOODLINK_CLEAN
TABLESPACE FOODLINK_DATA
AS
SELECT NULLIF(TRIM(Request_ID), '') AS Request_ID,
       TO_DATE(NULLIF(TRIM(Request_Date), ''), 'YYYY-MM-DD') AS Request_Date,
       INITCAP(TRIM(Request_Status)) AS Request_Status,
       TO_DATE(NULLIF(TRIM(Decision_Date), ''), 'YYYY-MM-DD') AS Decision_Date,
       NULLIF(TRIM(Rejection_Reason), '') AS Rejection_Reason,
       NULLIF(TRIM(Feedback_Message), '') AS Feedback_Message,
       NULLIF(TRIM(Donor_ID), '') AS Donor_ID,
       NULLIF(TRIM(Donor_Name), '') AS Donor_Name,
       INITCAP(TRIM(Donor_Type)) AS Donor_Type,
       NULLIF(TRIM(Donor_Email), '') AS Donor_Email,
       NULLIF(TRIM(Donor_Phone), '') AS Donor_Phone,
       NULLIF(TRIM(Donor_Address), '') AS Donor_Address,
       NULLIF(TRIM(Donor_District), '') AS Donor_District,
       NULLIF(TRIM(Org_ID), '') AS Org_ID,
       NULLIF(TRIM(Org_Name), '') AS Org_Name,
       INITCAP(TRIM(Org_Type)) AS Org_Type,
       NULLIF(TRIM(Org_Contact_Person), '') AS Org_Contact_Person,
       NULLIF(TRIM(Org_Email), '') AS Org_Email,
       NULLIF(TRIM(Org_Phone), '') AS Org_Phone,
       NULLIF(TRIM(Org_Address), '') AS Org_Address,
       NULLIF(TRIM(Org_District), '') AS Org_District,
       NULLIF(TRIM(Donation_ID), '') AS Donation_ID,
       NULLIF(TRIM(Food_Item), '') AS Food_Item,
       INITCAP(TRIM(Food_Category)) AS Food_Category,
       TO_NUMBER(NULLIF(TRIM(Quantity), '')) AS Quantity,
       INITCAP(TRIM(Unit)) AS Unit,
       NULLIF(TRIM(Dietary_Tags), '') AS Dietary_Tags,
       TO_DATE(NULLIF(TRIM(Expiry_Date), ''), 'YYYY-MM-DD') AS Expiry_Date,
       INITCAP(TRIM(Availability_Status)) AS Availability_Status,
       TO_DATE(NULLIF(TRIM(Pickup_Date), ''), 'YYYY-MM-DD') AS Pickup_Date,
       INITCAP(TRIM(Collection_Status)) AS Collection_Status,
       NULLIF(TRIM(Admin_ID), '') AS Admin_ID,
       NULLIF(TRIM(Admin_Name), '') AS Admin_Name,
       NULLIF(TRIM(Admin_Email), '') AS Admin_Email,
       INITCAP(TRIM(Record_Status)) AS Record_Status
FROM (
    SELECT NULLIF(TRIM(Request_ID), '') AS Request_ID, NULLIF(TRIM(Request_Date), '') AS Request_Date, NULLIF(TRIM(Request_Status), '') AS Request_Status, NULLIF(TRIM(Decision_Date), '') AS Decision_Date, NULLIF(TRIM(Rejection_Reason), '') AS Rejection_Reason, NULLIF(TRIM(Feedback_Message), '') AS Feedback_Message, NULLIF(TRIM(Donor_ID), '') AS Donor_ID, NULLIF(TRIM(Donor_Name), '') AS Donor_Name, NULLIF(TRIM(Donor_Type), '') AS Donor_Type, NULLIF(TRIM(Donor_Email), '') AS Donor_Email, NULLIF(TRIM(Donor_Phone), '') AS Donor_Phone, NULLIF(TRIM(Donor_Address), '') AS Donor_Address, NULLIF(TRIM(Donor_District), '') AS Donor_District, NULLIF(TRIM(Org_ID), '') AS Org_ID, NULLIF(TRIM(Org_Name), '') AS Org_Name, NULLIF(TRIM(Org_Type), '') AS Org_Type, NULLIF(TRIM(Org_Contact_Person), '') AS Org_Contact_Person, NULLIF(TRIM(Org_Email), '') AS Org_Email, NULLIF(TRIM(Org_Phone), '') AS Org_Phone, NULLIF(TRIM(Org_Address), '') AS Org_Address, NULLIF(TRIM(Org_District), '') AS Org_District, NULLIF(TRIM(Donation_ID), '') AS Donation_ID, NULLIF(TRIM(Food_Item), '') AS Food_Item, NULLIF(TRIM(Food_Category), '') AS Food_Category, NULLIF(TRIM(Quantity), '') AS Quantity, NULLIF(TRIM(Unit), '') AS Unit, NULLIF(TRIM(Dietary_Tags), '') AS Dietary_Tags, NULLIF(TRIM(Expiry_Date), '') AS Expiry_Date, NULLIF(TRIM(Availability_Status), '') AS Availability_Status, NULLIF(TRIM(Pickup_Date), '') AS Pickup_Date, NULLIF(TRIM(Collection_Status), '') AS Collection_Status, NULLIF(TRIM(Admin_ID), '') AS Admin_ID, NULLIF(TRIM(Admin_Name), '') AS Admin_Name, NULLIF(TRIM(Admin_Email), '') AS Admin_Email, NULLIF(TRIM(Record_Status), '') AS Record_Status,
           ROW_NUMBER() OVER (
               PARTITION BY NULLIF(TRIM(Request_ID), ''), NULLIF(TRIM(Request_Date), ''), NULLIF(TRIM(Request_Status), ''), NULLIF(TRIM(Decision_Date), ''), NULLIF(TRIM(Rejection_Reason), ''), NULLIF(TRIM(Feedback_Message), ''), NULLIF(TRIM(Donor_ID), ''), NULLIF(TRIM(Donor_Name), ''), NULLIF(TRIM(Donor_Type), ''), NULLIF(TRIM(Donor_Email), ''), NULLIF(TRIM(Donor_Phone), ''), NULLIF(TRIM(Donor_Address), ''), NULLIF(TRIM(Donor_District), ''), NULLIF(TRIM(Org_ID), ''), NULLIF(TRIM(Org_Name), ''), NULLIF(TRIM(Org_Type), ''), NULLIF(TRIM(Org_Contact_Person), ''), NULLIF(TRIM(Org_Email), ''), NULLIF(TRIM(Org_Phone), ''), NULLIF(TRIM(Org_Address), ''), NULLIF(TRIM(Org_District), ''), NULLIF(TRIM(Donation_ID), ''), NULLIF(TRIM(Food_Item), ''), NULLIF(TRIM(Food_Category), ''), NULLIF(TRIM(Quantity), ''), NULLIF(TRIM(Unit), ''), NULLIF(TRIM(Dietary_Tags), ''), NULLIF(TRIM(Expiry_Date), ''), NULLIF(TRIM(Availability_Status), ''), NULLIF(TRIM(Pickup_Date), ''), NULLIF(TRIM(Collection_Status), ''), NULLIF(TRIM(Admin_ID), ''), NULLIF(TRIM(Admin_Name), ''), NULLIF(TRIM(Admin_Email), ''), NULLIF(TRIM(Record_Status), '')
               ORDER BY Request_ID
           ) AS rn
    FROM FOODLINK_STAGING
)
WHERE rn = 1;

-- Record the before/after counts.
SELECT 'Raw staging rows' AS description, COUNT(*) AS row_count
FROM FOODLINK_STAGING
UNION ALL
SELECT 'Clean rows' AS description, COUNT(*) AS row_count
FROM FOODLINK_CLEAN;

-- Show how many duplicate rows were removed.
SELECT
    (SELECT COUNT(*) FROM FOODLINK_STAGING) -
    (SELECT COUNT(*) FROM FOODLINK_CLEAN) AS duplicate_rows_removed
FROM dual;

-- Quick checks for converted values and remaining duplicates.
SELECT COUNT(*) AS rows_with_missing_quantity
FROM FOODLINK_CLEAN
WHERE Quantity IS NULL;

SELECT COUNT(*) AS duplicate_request_ids
FROM (
    SELECT Request_ID
    FROM FOODLINK_CLEAN
    GROUP BY Request_ID
    HAVING COUNT(*) > 1
);

COMMIT;