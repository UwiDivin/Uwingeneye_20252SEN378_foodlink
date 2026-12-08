# FoodLink Logical Schema – Phase II

The logical design has ten related tables:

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

## Why these tables exist

- DONOR stores the source of surplus food once instead of repeating donor contact details on every donation.
- COMMUNITY_ORGANIZATION stores each recipient organization once.
- ADMINISTRATOR stores the administrator identity once.
- FOOD_CATEGORY and FOOD_ITEM separate category facts from food-item names.
- DONATION stores the donor, item, quantity, unit, expiry and availability of each donation.
- FOOD_REQUEST stores the request and its review decision.
- REQUEST_DONATION connects approved requests with donations and stores matching/collection information.
- DIETARY_TAG stores each tag once.
- DONATION_DIETARY_TAG allows a donation to have multiple tags without a comma-separated list in one column.

## Business assumptions

1. One donation row represents one food item and quantity. A donor offering different food items should have separate donation records.
2. A request may be fulfilled by more than one donation, and a donation may contribute to more than one request. REQUEST_DONATION therefore resolves a many-to-many relationship.
3. The uploaded sample currently contains 610 distinct request IDs and 610 distinct donation IDs, paired one-to-one. The junction-table design supports the broader FoodLink process even though the sample does not show multiple matches.
4. An administrator may be unassigned while a request is awaiting review.
5. Dietary tags are treated as properties of a donated food batch because the source stores them on each donation/request row. This should be confirmed against the final business rules.
6. Record_Status appears in the source row, but its owning entity is not established. Its placement in REQUEST_DONATION is provisional; confirm whether it describes a request, donation, match or another record before Phase IV.

## Normalization result

The design removes the comma-separated Dietary_Tags repeating group, partial dependencies from the composite request-donation key, and transitive dependencies through donor, organization, administrator, food item and category identifiers. The full step-by-step evidence is in [normalization.md](normalization.md).

## Implementation boundary

This is a logical design. Phase IV will add Oracle data types and sizes, physical constraints, delete rules, indexes, views, staging and loading scripts. The current CSV must be cleaned and validated during Phase IV, not altered during Phase II.
