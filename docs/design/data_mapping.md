# FoodLink Raw-to-3NF Data Mapping

This document maps all 35 source columns to the logical 3NF design. No source field is silently discarded. The mapping is based on the uploaded CSV and the design assumptions recorded in [normalization.md](normalization.md).

| Source column | 3NF table | 3NF column | Notes |
|---|---|---|---|
| Request_ID | FOOD_REQUEST | Request_ID | Request primary key |
| Request_Date | FOOD_REQUEST | Request_Date | Convert text to DATE in Phase IV |
| Request_Status | FOOD_REQUEST | Request_Status | Controlled status values |
| Decision_Date | FOOD_REQUEST | Decision_Date | Nullable while pending |
| Rejection_Reason | FOOD_REQUEST | Rejection_Reason | Nullable unless rejected |
| Feedback_Message | FOOD_REQUEST | Feedback_Message | Nullable until feedback is recorded |
| Donor_ID | DONOR | Donor_ID | Donor primary key |
| Donor_Name | DONOR | Donor_Name | Donor descriptive attribute |
| Donor_Type | DONOR | Donor_Type | Donor category/type |
| Donor_Email | DONOR | Donor_Email | Contact field; sample uses example domains |
| Donor_Phone | DONOR | Donor_Phone | Contact field; sample uses +1-555 numbers |
| Donor_Address | DONOR | Donor_Address | Donor address |
| Donor_District | DONOR | Donor_District | District/location label; sample labels are not Rwandan districts |
| Org_ID | COMMUNITY_ORGANIZATION | Org_ID | Organization primary key |
| Org_Name | COMMUNITY_ORGANIZATION | Org_Name | Organization descriptive attribute |
| Org_Type | COMMUNITY_ORGANIZATION | Org_Type | Organization category |
| Org_Contact_Person | COMMUNITY_ORGANIZATION | Contact_Person | Contact person |
| Org_Email | COMMUNITY_ORGANIZATION | Org_Email | Contact field |
| Org_Phone | COMMUNITY_ORGANIZATION | Org_Phone | Contact field |
| Org_Address | COMMUNITY_ORGANIZATION | Org_Address | Organization address |
| Org_District | COMMUNITY_ORGANIZATION | Org_District | District/location label |
| Donation_ID | DONATION | Donation_ID | Donation primary key |
| Food_Item | FOOD_ITEM | Food_Item_Name | Generate Food_Item_ID as a surrogate key in Phase IV |
| Food_Category | FOOD_CATEGORY | Category_Name | Generate Category_ID; category name is unique in the sample |
| Quantity | DONATION | Quantity | Numeric quantity; retain source unit separately |
| Unit | DONATION | Unit | Unit associated with the donated quantity |
| Dietary_Tags | Excluded from operational schema | — | Retained in the raw CSV for traceability but not loaded; dietary filtering is outside the current project scope |
| Expiry_Date | DONATION | Expiry_Date | Convert text to DATE in Phase IV |
| Availability_Status | DONATION | Availability_Status | Controlled status values |
| Pickup_Date | REQUEST_DONATION | Pickup_Date | Nullable when no collection date exists |
| Collection_Status | REQUEST_DONATION | Collection_Status | Nullable when no collection status exists |
| Admin_ID | ADMINISTRATOR and FOOD_REQUEST | Admin_ID | Administrator primary key, referenced by request |
| Admin_Name | ADMINISTRATOR | Admin_Name | Administrator descriptive attribute |
| Admin_Email | ADMINISTRATOR | Admin_Email | Administrator contact field |
| Record_Status | DONATION | Record_Status | Treated as the lifecycle state of the donated-food record; this best fits its observed relationship with donation availability in the sample |

## Request-donation row association

Each source row contains both `Request_ID` and `Donation_ID`. Individually, these values identify rows in FOOD_REQUEST and DONATION; together, the pair is also represented by one `(Request_ID, Donation_ID)` row in REQUEST_DONATION. This preserves the source association without claiming that every pair was approved or actually allocated. Request status determines whether fulfilment may proceed.

## Generated identifiers

The source has names for food items, categories and dietary tags but no separate IDs for them. Phase IV will generate surrogate keys for FOOD_ITEM, FOOD_CATEGORY and DIETARY_TAG. Those keys are implementation identifiers and do not represent missing source values.

## Type conversions and cleaning checklist

- Request_Date, Decision_Date, Expiry_Date and Pickup_Date: text to Oracle DATE.
- Quantity: validate and load as NUMBER; Unit remains a separate text/code value.
- Dietary_Tags: intentionally excluded from the eight-table operational schema; the original values remain in the unchanged raw CSV.
- Status and type fields: validate against the observed value lists before adding CHECK constraints.
- Exact duplicate rows: investigate and remove under a documented Phase IV rule, not during Phase II.
- Record_Status: retain on DONATION as the lifecycle state of a donation listing, separate from Availability_Status (whether the food is available, collected, expired or unavailable). This is a documented business assumption based on the observed sample pattern.
- Contact and location values: retain as synthetic examples for this exercise unless the project replaces them with verified Rwanda-specific test values.
