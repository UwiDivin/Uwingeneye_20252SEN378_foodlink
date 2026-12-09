-- FoodLink Rwanda - demonstration queries
-- Student: Uwingeneye Divin | ID: 20252SEN378 | Group: I
-- Run in the FoodLink PDB using SQL Developer (F5).

-- 1. Reporting view: donations with donor, item and category details.
SELECT *
FROM vw_donation_report
FETCH FIRST 20 ROWS ONLY;

-- 2. Summary view: donation totals by availability.
SELECT *
FROM vw_donation_summary
ORDER BY Availability_Status;

-- 3. Read-only request view.
SELECT *
FROM vw_community_requests
FETCH FIRST 20 ROWS ONLY;

-- 4. Join across the main donation tables.
SELECT d.Donation_ID, dn.Donor_Name, fi.Food_Item_Name,
       fc.Category_Name, d.Quantity, d.Unit
FROM DONATION d
JOIN DONOR dn ON dn.Donor_ID = d.Donor_ID
JOIN FOOD_ITEM fi ON fi.Food_Item_ID = d.Food_Item_ID
JOIN FOOD_CATEGORY fc ON fc.Category_ID = fi.Category_ID
FETCH FIRST 20 ROWS ONLY;

-- 5. GROUP BY: total donated quantity by food item and unit.
SELECT fi.Food_Item_Name, d.Unit, SUM(d.Quantity) AS Total_Quantity
FROM DONATION d
JOIN FOOD_ITEM fi ON fi.Food_Item_ID = d.Food_Item_ID
GROUP BY fi.Food_Item_Name, d.Unit
ORDER BY fi.Food_Item_Name, d.Unit;

-- 6. Subquery: donations with quantities above the overall average.
SELECT Donation_ID, Quantity, Unit
FROM DONATION
WHERE Quantity > (SELECT AVG(Quantity) FROM DONATION)
ORDER BY Quantity DESC;

-- 7. Compare access paths for the function-based donor-name index.
-- The FULL hint shows the table-scan plan for comparison.
EXPLAIN PLAN SET STATEMENT_ID = 'DONOR_NAME_FULL_SCAN' FOR
SELECT /*+ FULL(d) */ Donor_ID, Donor_Name
FROM DONOR d
WHERE UPPER(Donor_Name) = 'SOFIA MARTINS';

SELECT * FROM TABLE(
  DBMS_XPLAN.DISPLAY(NULL, 'DONOR_NAME_FULL_SCAN', 'BASIC +PREDICATE')
);

-- The INDEX hint asks Oracle to use the function-based index.
EXPLAIN PLAN SET STATEMENT_ID = 'DONOR_NAME_INDEX' FOR
SELECT /*+ INDEX(d idx_donor_name_upper) */ Donor_ID, Donor_Name
FROM DONOR d
WHERE UPPER(Donor_Name) = 'SOFIA MARTINS';

SELECT * FROM TABLE(
  DBMS_XPLAN.DISPLAY(NULL, 'DONOR_NAME_INDEX', 'BASIC +PREDICATE')
);

-- Note: EXPLAIN PLAN shows the optimizer's estimated plan, not actual runtime.
