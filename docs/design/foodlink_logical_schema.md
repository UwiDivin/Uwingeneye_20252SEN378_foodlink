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
- DONATION stores the donor, item, quantity, unit, expiry, availability and record lifecycle of each donation.
- FOOD_REQUEST stores the request and its review decision.
- REQUEST_DONATION records the association between a request and a donation and stores matching/collection information. Only an approved request should proceed to fulfilment and collection.
- DIETARY_TAG stores each tag once.
- DONATION_DIETARY_TAG allows a donation to have multiple tags without a comma-separated list in one column.

## Business assumptions

1. One donation row represents one food item and quantity. A donor offering different food items should have separate donation records.
2. A request may be fulfilled by more than one donation, and a donation may contribute to more than one request. REQUEST_DONATION therefore resolves a many-to-many relationship.
3. The uploaded sample currently contains 610 distinct request IDs and 610 distinct donation IDs, paired one-to-one. This source pairing does not prove that a donation was approved or actually allocated; the sample includes requests in different decision states. The junction table represents the recorded request-donation association, while request status determines whether fulfilment may proceed. The design supports multiple matches in the operational system.
4. An administrator may be unassigned while a request is awaiting review.
5. Dietary tags are treated as properties of a donated food batch because the source stores them on each donation/request row. This should be confirmed against the final business rules.
6. Record_Status is assigned to DONATION as the lifecycle state of a donation listing. In the supplied rows, Active is associated with Available or Collected donations in most cases, while Archived is associated with Expired or Unavailable donations. Deactivated is less consistent, so this remains a documented business assumption to validate with the lecturer or business rules. Availability_Status remains a separate attribute describing the food's availability.

## Normalization result

The design removes the comma-separated Dietary_Tags repeating group, partial dependencies from the composite request-donation key, and transitive dependencies through donor, organization, administrator, food item and category identifiers. The full step-by-step evidence is in [normalization.md](normalization.md).

## Implementation boundary

This is a logical design. Phase IV will add Oracle data types and sizes, physical constraints, delete rules, indexes, views, staging and loading scripts. The current CSV must be cleaned and validated during Phase IV, not altered during Phase II.
