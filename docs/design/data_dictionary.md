# FoodLink Logical Data Dictionary (3NF)

This is the Phase II logical dictionary. It records meanings, keys, required/optional status and uniqueness. Oracle data types and column sizes are intentionally omitted; those belong in Phase IV.

## 1. DONOR

Stores businesses or individuals that offer surplus food.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Donor_ID | Donor identifier | PK | Yes | Yes |
| Donor_Name | Donor or business name | — | Yes | No |
| Donor_Type | Type of donor | — | Yes | No |
| Donor_Email | Contact email | — | No | No |
| Donor_Phone | Contact phone | — | No | No |
| Donor_Address | Street/address details | — | No | No |
| Donor_District | District/location | — | No | No |

## 2. COMMUNITY_ORGANIZATION

Stores recipient organizations that submit food requests.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Org_ID | Organization identifier | PK | Yes | Yes |
| Org_Name | Organization name | — | Yes | No |
| Org_Type | Organization type | — | Yes | No |
| Contact_Person | Organization contact person | — | No | No |
| Org_Email | Organization email | — | No | No |
| Org_Phone | Organization phone | — | No | No |
| Org_Address | Organization address | — | No | No |
| Org_District | Organization district/location | — | No | No |

## 3. ADMINISTRATOR

Stores administrators who review requests.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Admin_ID | Administrator identifier | PK | Yes | Yes |
| Admin_Name | Administrator name | — | Yes | No |
| Admin_Email | Administrator email | — | No | No |

## 4. FOOD_CATEGORY

Stores food categories separately from food-item names.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Category_ID | Generated category identifier | PK | Yes | Yes |
| Category_Name | Category label | UQ | Yes | Yes |

## 5. FOOD_ITEM

Stores the catalogue of food-item names and their category.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Food_Item_ID | Generated food-item identifier | PK | Yes | Yes |
| Food_Item_Name | Food name from the source | UQ | Yes | Yes |
| Category_ID | Category of the food item | FK | Yes | No |

## 6. DONATION

Stores each food donation offered by a donor.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Donation_ID | Donation identifier | PK | Yes | Yes |
| Donor_ID | Donor who offered the food | FK | Yes | No |
| Food_Item_ID | Food item being donated | FK | Yes | No |
| Quantity | Amount of food offered | — | Yes | No |
| Unit | Measurement unit for quantity | — | Yes | No |
| Expiry_Date | Date the food expires | — | Yes | No |
| Availability_Status | Current donation availability state | — | Yes | No |
| Record_Status | Lifecycle state of the donation record (Active, Archived or Deactivated) | — | Yes | No |

## 7. FOOD_REQUEST

Stores a request submitted by a community organization and its review information.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Request_ID | Request identifier | PK | Yes | Yes |
| Org_ID | Organization submitting the request | FK | Yes | No |
| Admin_ID | Administrator assigned to review it | FK | No (until assigned) | No |
| Request_Date | Date submitted | — | Yes | No |
| Request_Status | Pending, Approved or Rejected | — | Yes | No |
| Decision_Date | Date the request was decided | — | No while pending | No |
| Rejection_Reason | Reason for rejection | — | No unless rejected | No |
| Feedback_Message | Message sent to the organization | — | No | No |

## 8. REQUEST_DONATION

Resolves the many-to-many association between requests and donations. The supplied CSV contains one donation paired with each distinct request, but that source pairing does not prove approval or completed allocation. Only approved requests should proceed to fulfilment and collection. The operational design can support several donations for one request or one donation serving several requests.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Request_ID | Matched request | PK, FK | Yes | Composite key |
| Donation_ID | Matched donation | PK, FK | Yes | Composite key |
| Pickup_Date | Planned/actual collection date | — | No | No |
| Collection_Status | Collection progress/status | — | No | No |

The composite primary key is `(Request_ID, Donation_ID)`. This table contains only matching and collection attributes.

## 9. DIETARY_TAG

Stores the allowed dietary or food-suitability labels.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Tag_ID | Generated tag identifier | PK | Yes | Yes |
| Tag_Name | Dietary/allergen/suitability label | UQ | Yes | Yes |

## 10. DONATION_DIETARY_TAG

Resolves the many-to-many relationship between donations and dietary tags.

| Column | Meaning | Key | Required | Unique |
|---|---|---|---|---|
| Donation_ID | Donation associated with the tag | PK, FK | Yes | Composite key |
| Tag_ID | Dietary tag associated with the donation | PK, FK | Yes | Composite key |

## Relationships and cardinality

| Parent | Child | Relationship | Optionality |
|---|---|---|---|
| DONOR | DONATION | 1 to many | A donor may have zero or many donations; each donation has one donor |
| FOOD_CATEGORY | FOOD_ITEM | 1 to many | A category may classify zero or many items; each item has one category |
| FOOD_ITEM | DONATION | 1 to many | An item may appear in zero or many donations; each donation has one item |
| COMMUNITY_ORGANIZATION | FOOD_REQUEST | 1 to many | An organization may submit zero or many requests; each request belongs to one organization |
| ADMINISTRATOR | FOOD_REQUEST | 1 to many | An administrator may review zero or many requests; a request may be unassigned or have one administrator |
| FOOD_REQUEST | REQUEST_DONATION | 1 to many | A request may be matched to zero or many donations |
| DONATION | REQUEST_DONATION | 1 to many | A donation may be matched to zero or many requests |
| DONATION | DONATION_DIETARY_TAG | 1 to many | A donation may have zero or many tags |
| DIETARY_TAG | DONATION_DIETARY_TAG | 1 to many | A tag may describe zero or many donations |

## Design notes

- IDs are logical identifiers. Surrogate IDs for categories, food items and tags will be generated in Phase IV.
- Contact fields are not marked unique because the source does not establish that each contact method is globally unique.
- Request_Donation and Donation_Dietary_Tag are junction tables that resolve many-to-many relationships.
- Oracle data types, sizes, constraint names and delete actions are deliberately deferred to Phase IV.
