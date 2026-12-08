# Phase II Normalization – FoodLink Food Donation Dataset

## 1. Dataset and purpose

The source CSV contains 650 rows and 35 columns. One row represents one request paired with one donation record. Donor, organization, administrator and food-item details repeat across rows. The `Dietary_Tags` field can contain several comma-separated values in one cell.

There are 40 exact duplicate rows, leaving 610 distinct rows after exact-duplicate comparison. They are reported, not removed, in Phase II. The dataset is synthetic demonstration data; the examples below are copied from actual source rows and should not be described as real Rwanda transactions.

The logical design separates the entities and uses junction tables for request-donation matching and donation-dietary-tag associations. The many-to-many request/donation relationship is a design rule for the intended system; the supplied sample itself pairs each distinct request ID with one distinct donation ID. That source pairing is not proof of approval or actual allocation, because the sample includes requests in different decision states.

## 2. Unnormalized Form (UNF)

The original CSV is one wide relation. It stores donor, organization, request, donation, administrator and collection information together. `Dietary_Tags` may contain multiple values in one cell.

Example source rows (selected columns, copied from the CSV):

| Request_ID | Donation_ID | Donor_Name | Org_Name | Food_Item | Quantity | Unit | Dietary_Tags |
|---|---|---|---|---|---:|---|---|
| REQ0001 | DNT0001 | Sofia Martins | Unity Youth Center | Croissants | 30 | pcs | Gluten-Free |
| REQ0002 | DNT0002 | Urban Spice Caterers | Good Neighbors Pantry | Bottled Water | 15 | bottles | Vegetarian, Vegan |
| REQ0003 | DNT0003 | Spice Route Restaurant | Community Care Network | Orange Juice | 50 | litres | Gluten-Free |
| REQ0004 | DNT0004 | Priya Nair | Good Neighbors Pantry | Apples | 10 | kg | Contains Dairy, Ready-to-Eat |

**UNF issue:** the dietary-tag list is a repeating group within one cell. Descriptive details about donors and organizations are also repeated in the wide file.

## 3. First Normal Form (1NF)

A relation is in 1NF when each cell contains one atomic value and each row can be identified.

The comma-separated `Dietary_Tags` value is split into one tag per row in a separate donation-tag relation. The request/donation data is kept as atomic values; the matching relation is identified by the composite key `(Request_ID, Donation_ID)`.

Example atomic request-donation rows:

| Request_ID | Donation_ID | Donor_ID | Org_ID | Food_Item | Quantity | Unit |
|---|---|---|---|---|---:|---|
| REQ0001 | DNT0001 | DON028 | ORG005 | Croissants | 30 | pcs |
| REQ0002 | DNT0002 | DON007 | ORG012 | Bottled Water | 15 | bottles |
| REQ0003 | DNT0003 | DON022 | ORG014 | Orange Juice | 50 | litres |
| REQ0004 | DNT0004 | DON030 | ORG012 | Apples | 10 | kg |

Example rows after splitting the repeating tag values:

| Donation_ID | Tag_Name |
|---|---|
| DNT0001 | Gluten-Free |
| DNT0002 | Vegetarian |
| DNT0002 | Vegan |
| DNT0003 | Gluten-Free |
| DNT0004 | Contains Dairy |
| DNT0004 | Ready-to-Eat |

**Dependency removed:** the repeating group of dietary tags is removed by storing one tag per donation-tag row. Each field in the resulting relations contains a single value.

## 4. Second Normal Form (2NF)

The 1NF request-donation relation uses the composite key `(Request_ID, Donation_ID)`. Request details depend on `Request_ID` alone, while donation details depend on `Donation_ID` alone. These are partial dependencies, so request and donation details are separated. The source request-donation association and matching-specific collection information remain in the junction table. A recorded association is not treated as completed allocation; only approved requests may proceed to fulfilment.

### FOOD_REQUEST (2NF stage)

| Request_ID | Request_Date | Request_Status | Org_ID | Org_Name |
|---|---|---|---|---|
| REQ0001 | 2026-07-10 | Pending | ORG005 | Unity Youth Center |
| REQ0002 | 2026-08-01 | Rejected | ORG012 | Good Neighbors Pantry |
| REQ0003 | 2026-05-21 | Rejected | ORG014 | Community Care Network |

### DONATION (2NF stage)

| Donation_ID | Donor_ID | Food_Item | Quantity | Unit |
|---|---|---|---:|---|
| DNT0001 | DON028 | Croissants | 30 | pcs |
| DNT0002 | DON007 | Bottled Water | 15 | bottles |
| DNT0003 | DON022 | Orange Juice | 50 | litres |
| DNT0004 | DON030 | Apples | 10 | kg |

### REQUEST_DONATION (2NF stage)

| Request_ID | Donation_ID | Pickup_Date | Collection_Status |
|---|---|---|---|
| REQ0001 | DNT0001 | — | — |
| REQ0002 | DNT0002 | — | — |
| REQ0003 | DNT0003 | — | — |
| REQ0004 | DNT0004 | — | — |

**Dependency removed:** request attributes depend only on `Request_ID`, and donation attributes depend only on `Donation_ID`, not on the whole composite matching key. They are moved out of the junction relation.

## 5. Third Normal Form (3NF)

A relation is in 3NF when it is in 2NF and non-key attributes do not depend on other non-key attributes.

The 2NF request table still contains organization name, which depends on `Org_ID`, not directly on `Request_ID`. The donation table repeats donor and food-item details. Food category depends on food item, while administrator name and email depend on administrator ID. These transitive dependencies are removed by storing each entity's descriptive attributes in its own table.

The resulting logical tables are:

1. DONOR
2. COMMUNITY_ORGANIZATION
3. ADMINISTRATOR
4. FOOD_CATEGORY
5. FOOD_ITEM
6. DONATION
7. FOOD_REQUEST
8. REQUEST_DONATION
9. DIETARY_TAG
10. DONATION_DIETARY_TAG

### 3NF sample rows

The generated numeric keys below are **illustrative logical IDs** for showing the foreign-key relationships. They will be generated during Phase IV; they are not values from the raw CSV.

**DONOR**

| Donor_ID | Donor_Name | Donor_Type |
|---|---|---|
| DON028 | Sofia Martins | Individual |
| DON007 | Urban Spice Caterers | Wholesaler |
| DON022 | Spice Route Restaurant | Supermarket |
| DON030 | Priya Nair | Individual |

**COMMUNITY_ORGANIZATION**

| Org_ID | Org_Name | Org_Type |
|---|---|---|
| ORG005 | Unity Youth Center | Youth Center |
| ORG012 | Good Neighbors Pantry | Food Bank |
| ORG014 | Community Care Network | Charity |

**ADMINISTRATOR**

| Admin_ID | Admin_Name |
|---|---|
| ADM003 | Yasmin Ali |
| ADM005 | Chloe Dubois |
| ADM002 | Mark Fernandez |

**FOOD_CATEGORY**

| Category_ID | Category_Name |
|---|---|
| 1 | Bakery |
| 2 | Beverages |
| 3 | Fresh Produce |

**FOOD_ITEM**

| Food_Item_ID | Food_Item_Name | Category_ID |
|---|---|---:|
| 101 | Croissants | 1 |
| 102 | Bottled Water | 2 |
| 103 | Orange Juice | 2 |
| 104 | Apples | 3 |

**FOOD_REQUEST**

| Request_ID | Org_ID | Admin_ID | Request_Status |
|---|---|---|---|
| REQ0001 | ORG005 | ADM003 | Pending |
| REQ0002 | ORG012 | ADM005 | Rejected |
| REQ0003 | ORG014 | ADM002 | Rejected |
| REQ0004 | ORG012 | ADM002 | Rejected |

**DONATION**

| Donation_ID | Donor_ID | Food_Item_ID | Quantity | Unit | Availability_Status | Record_Status |
|---|---|---:|---:|---|---|---|
| DNT0001 | DON028 | 101 | 30 | pcs | Expired | Archived |
| DNT0002 | DON007 | 102 | 15 | bottles | Available | Active |
| DNT0003 | DON022 | 103 | 50 | litres | Expired | Archived |
| DNT0004 | DON030 | 104 | 10 | kg | Expired | Archived |

**REQUEST_DONATION**

| Request_ID | Donation_ID | Pickup_Date | Collection_Status |
|---|---|---|---|
| REQ0001 | DNT0001 | — | — |
| REQ0002 | DNT0002 | — | — |
| REQ0003 | DNT0003 | — | — |
| REQ0004 | DNT0004 | — | — |

`Record_Status` is stored in DONATION, not in this junction table. It is treated as the lifecycle state of a donation listing. This assumption is supported by the sample pattern: Active records are mostly Available or Collected, and Archived records are Expired or Unavailable. Deactivated records are mixed, so confirm this interpretation against the lecturer's business rules before Phase IV.

**DIETARY_TAG**

| Tag_ID | Tag_Name |
|---:|---|
| 1 | Gluten-Free |
| 2 | Vegetarian |
| 3 | Vegan |
| 4 | Contains Dairy |
| 5 | Ready-to-Eat |

**DONATION_DIETARY_TAG**

| Donation_ID | Tag_ID |
|---|---:|
| DNT0001 | 1 |
| DNT0002 | 2 |
| DNT0002 | 3 |
| DNT0003 | 1 |
| DNT0004 | 4 |
| DNT0004 | 5 |

**What changed:** donor, organization, administrator, food-item and food-category facts are stored once and referenced by keys. The multi-valued dietary tags are represented through `DIETARY_TAG` and `DONATION_DIETARY_TAG`. The examples now use the same keys and columns as the logical data dictionary and ERD.

## 6. Functional dependencies used

- `Donor_ID → Donor_Name, Donor_Type, Donor_Email, Donor_Phone, Donor_Address, Donor_District`
- `Org_ID → Org_Name, Org_Type, Org_Contact_Person, Org_Email, Org_Phone, Org_Address, Org_District`
- `Admin_ID → Admin_Name, Admin_Email`
- `Food_Item_Name → Category_Name` (consistent in the supplied file)
- `Donation_ID → Donor_ID, Food_Item_Name, Quantity, Unit, Expiry_Date, Availability_Status, Record_Status`
- `Request_ID → Request_Date, Request_Status, Decision_Date, Rejection_Reason, Feedback_Message, Org_ID, Admin_ID`
- `(Request_ID, Donation_ID) → Pickup_Date, Collection_Status`
- `(Donation_ID, Tag_ID)` identifies one donation-tag association.

These dependencies reflect the supplied file and stated FoodLink workflow. Validate them against the data before adding database constraints in Phase IV.

## 7. Relationship overview

- One donor can make many donations.
- One food category can classify many food items.
- One food item can appear in many donations.
- One community organization can submit many requests.
- One administrator can review many requests; a request may be unassigned until reviewed.
- Requests and donations have a many-to-many relationship resolved by REQUEST_DONATION.
- Donations and dietary tags have a many-to-many relationship resolved by DONATION_DIETARY_TAG.

See [the logical ERD](erd.mmd) and [the data dictionary](data_dictionary.md).
