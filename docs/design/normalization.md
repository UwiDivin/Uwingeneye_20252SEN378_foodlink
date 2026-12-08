# Phase II Normalization – FoodLink Food Donation Dataset

## 1. Dataset and purpose

The dataset contains 650 rows and 35 columns. One row represents one food request paired with one donation record. It repeats donor, organization, administrator and food-item descriptions across rows. It also stores multiple dietary tags in one comma-separated field.

There are 40 exact duplicate rows, leaving 610 distinct source rows when exact duplicates are compared. They are reported, not removed, in Phase II. See [the dataset card](../../data/dataset_card.md).

The design below separates the business entities and keeps a request-to-donation matching table. This supports FoodLink's business process, where one request may be fulfilled by more than one donation and one donation may contribute to more than one request. The supplied sample currently shows 610 distinct request IDs and 610 distinct donation IDs paired one-to-one; the many-to-many design is a business rule for the system, not a claim that the sample already demonstrates multiple matches.

## 2. Unnormalized Form (UNF)

The original CSV is one wide relation. Donor, organization, request, donation, administrator and collection information are stored together. The `Dietary_Tags` field may contain several values separated by commas, so it is a repeating group inside one cell.

Example source rows (contact names are represented by their source IDs in this report):

| Request_ID | Donation_ID | Donor_ID | Org_ID | Food_Item | Quantity | Unit | Dietary_Tags |
|---|---|---|---|---|---:|---|---|
| REQ0001 | DNT0001 | DON028 | ORG005 | Croissants | 30 | pcs | Gluten-Free |
| REQ0002 | DNT0002 | DON007 | ORG012 | Bottled Water | 15 | bottles | Vegetarian, Vegan |
| REQ0003 | DNT0003 | DON022 | ORG014 | Orange Juice | 50 | litres | Gluten-Free |
| REQ0004 | DNT0004 | DON030 | ORG012 | Apples | 10 | kg | Contains Dairy, Ready-to-Eat |

**UNF issue:** `Dietary_Tags` can hold more than one value, and descriptive details about the same donor, organization and administrator repeat in many rows.

## 3. First Normal Form (1NF)

A relation is in 1NF when each cell contains one atomic value and each row is identifiable.

The request-donation row is retained, but the multi-valued `Dietary_Tags` field is separated into individual tag rows. The matching relation uses the composite key `(Request_ID, Donation_ID)`; the tag relation uses `(Donation_ID, Tag_Name)`.

Example atomic request-donation rows:

| Request_ID | Donation_ID | Donor_ID | Org_ID | Food_Item | Quantity | Unit |
|---|---|---|---|---|---:|---|
| REQ0001 | DNT0001 | DON028 | ORG005 | Croissants | 30 | pcs |
| REQ0002 | DNT0002 | DON007 | ORG012 | Bottled Water | 15 | bottles |
| REQ0003 | DNT0003 | DON022 | ORG014 | Orange Juice | 50 | litres |

Example rows after splitting the repeating tag values:

| Donation_ID | Tag_Name |
|---|---|
| DNT0001 | Gluten-Free |
| DNT0002 | Vegetarian |
| DNT0002 | Vegan |
| DNT0003 | Gluten-Free |
| DNT0004 | Contains Dairy |
| DNT0004 | Ready-to-Eat |

**Dependency removed:** the repeating group of dietary tags is removed by storing one tag per donation-tag row. All individual columns in the request-donation relation now hold single values.

## 4. Second Normal Form (2NF)

The 1NF request-donation relation has a composite key: `(Request_ID, Donation_ID)`. Request details depend on `Request_ID` alone, while donation details depend on `Donation_ID` alone. These are partial dependencies, so the relation is split into separate request and donation tables. Matching-specific collection information remains in the junction table.

### FOOD_REQUEST (2NF stage)

| Request_ID | Request_Date | Request_Status | Org_ID | Org_Name |
|---|---|---|---|---|
| REQ0001 | 2026-07-10 | Pending | ORG005 | Organization represented by ORG005 |
| REQ0002 | 2026-08-01 | Rejected | ORG012 | Organization represented by ORG012 |
| REQ0003 | 2026-05-21 | Rejected | ORG014 | Organization represented by ORG014 |

### DONATION (2NF stage)

| Donation_ID | Donor_ID | Food_Item | Quantity | Unit |
|---|---|---|---:|---|
| DNT0001 | DON028 | Croissants | 30 | pcs |
| DNT0002 | DON007 | Bottled Water | 15 | bottles |
| DNT0003 | DON022 | Orange Juice | 50 | litres |

### REQUEST_DONATION (2NF stage)

| Request_ID | Donation_ID | Pickup_Date | Collection_Status |
|---|---|---|---|
| REQ0001 | DNT0001 | — | — |
| REQ0002 | DNT0002 | — | — |
| REQ0003 | DNT0003 | — | — |

**Dependency removed:** request attributes depend only on `Request_ID`, and donation attributes depend only on `Donation_ID`, not on the whole composite matching key. They are moved out of the junction relation.

## 5. Third Normal Form (3NF)

A relation is in 3NF when it is in 2NF and non-key attributes do not depend on other non-key attributes.

The 2NF request table still repeats organization details. The donation table repeats donor and food-item details. The food category depends on the food item, and administrator name/email depend on administrator ID. These transitive dependencies are removed by creating separate entity tables.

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

**DONOR**

| Donor_ID | Donor_Name | Donor_Type |
|---|---|---|
| DON028 | Donor DON028 | Individual |
| DON007 | Donor DON007 | Wholesaler |
| DON022 | Donor DON022 | Supermarket |

**COMMUNITY_ORGANIZATION**

| Org_ID | Org_Name | Org_Type |
|---|---|---|
| ORG005 | Organization ORG005 | Youth Center |
| ORG012 | Organization ORG012 | Food Bank |
| ORG014 | Organization ORG014 | Charity |

**FOOD_ITEM and FOOD_CATEGORY**

| Food_Item_Name | Category_Name |
|---|---|
| Croissants | Bakery |
| Bottled Water | Beverages |
| Orange Juice | Beverages |

**FOOD_REQUEST**

| Request_ID | Org_ID | Admin_ID | Request_Status |
|---|---|---|---|
| REQ0001 | ORG005 | ADM003 | Pending |
| REQ0002 | ORG012 | ADM005 | Rejected |
| REQ0003 | ORG014 | ADM002 | Rejected |

**DONATION**

| Donation_ID | Donor_ID | Food_Item_Name | Quantity | Unit |
|---|---|---|---:|---|
| DNT0001 | DON028 | Croissants | 30 | pcs |
| DNT0002 | DON007 | Bottled Water | 15 | bottles |
| DNT0003 | DON022 | Orange Juice | 50 | litres |

**DONATION_DIETARY_TAG**

| Donation_ID | Tag_Name |
|---|---|
| DNT0001 | Gluten-Free |
| DNT0002 | Vegetarian |
| DNT0002 | Vegan |

**What changed:** donor, organization, administrator, food-item and food-category facts are stored once and referenced by keys. The multi-valued dietary tags are represented through a junction table.

## 6. Functional dependencies used

- `Donor_ID → Donor_Name, Donor_Type, Donor_Email, Donor_Phone, Donor_Address, Donor_District`
- `Org_ID → Org_Name, Org_Type, Org_Contact_Person, Org_Email, Org_Phone, Org_Address, Org_District`
- `Admin_ID → Admin_Name, Admin_Email`
- `Food_Item_Name → Category_Name` (consistent in the supplied file)
- `Donation_ID → Donor_ID, Food_Item_Name, Quantity, Unit, Expiry_Date, Availability_Status`
- `Request_ID → Request_Date, Request_Status, Decision_Date, Rejection_Reason, Feedback_Message, Org_ID, Admin_ID`
- `(Request_ID, Donation_ID) → Pickup_Date, Collection_Status, Record_Status`
- `(Donation_ID, Tag_ID)` identifies one donation-tag association.

These dependencies are based on the supplied data and the stated FoodLink workflow. The final implementation should validate them before adding database constraints.

## 7. Relationship overview

- One donor can make many donations.
- One food category can classify many food items.
- One food item can appear in many donations.
- One community organization can submit many requests.
- One administrator can review many requests; a request may be unassigned until reviewed.
- Requests and donations have a many-to-many relationship resolved by REQUEST_DONATION.
- Donations and dietary tags have a many-to-many relationship resolved by DONATION_DIETARY_TAG.

See [the logical ERD](erd.mmd) and [the data dictionary](data_dictionary.md).
