-- FoodLink Rwanda - Phase IV: indexes
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Project: FoodLink Rwanda - Food Waste Reduction and Redistribution Management System

-- 1. Indexes for foreign keys
CREATE INDEX idx_item_category
ON FOOD_ITEM(Category_ID)
TABLESPACE FOODLINK_IDX;

CREATE INDEX idx_donation_donor
ON DONATION(Donor_ID)
TABLESPACE FOODLINK_IDX;

CREATE INDEX idx_donation_item
ON DONATION(Food_Item_ID)
TABLESPACE FOODLINK_IDX;

CREATE INDEX idx_request_org
ON FOOD_REQUEST(Org_ID)
TABLESPACE FOODLINK_IDX;

CREATE INDEX idx_request_admin
ON FOOD_REQUEST(Admin_ID)
TABLESPACE FOODLINK_IDX;

CREATE INDEX idx_rd_donation
ON REQUEST_DONATION(Donation_ID)
TABLESPACE FOODLINK_IDX;

-- 2. Composite index for donation searches
CREATE INDEX idx_donation_status_expiry
ON DONATION(Availability_Status, Expiry_Date)
TABLESPACE FOODLINK_IDX;

-- 3. Function-based index for donor-name searches
CREATE INDEX idx_donor_name_upper
ON DONOR(UPPER(Donor_Name))
TABLESPACE FOODLINK_IDX;
