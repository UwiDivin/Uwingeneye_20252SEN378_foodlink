# FoodLink Logical Schema – Phase II

The logical design has eight related tables:

1. DONOR
2. COMMUNITY_ORGANIZATION
3. ADMINISTRATOR
4. FOOD_CATEGORY
5. FOOD_ITEM
6. DONATION
7. FOOD_REQUEST
8. REQUEST_DONATION


## Why these tables exist

- DONOR stores the source of surplus food once instead of repeating donor contact details on every donation.
- COMMUNITY_ORGANIZATION stores each recipient organization once.
- ADMINISTRATOR stores the administrator identity once.
- FOOD_CATEGORY and FOOD_ITEM separate category facts from food-item names.
- DONATION stores the donor, item, quantity, unit, expiry, availability and record lifecycle of each donation.
- FOOD_REQUEST stores the request and its review decision.
- REQUEST_DONATION records the association between a request and a donation and stores matching/collection information. Only an approved request should proceed to fulfilment and collection.

## Business assumptions

1. One donation row represents one food item and quantity. A donor offering different food items should have separate donation records.
2. A request may be fulfilled by more than one donation, and a donation may contribute to more than one request. REQUEST_DONATION therefore resolves a many-to-many relationship.
3. The uploaded sample currently contains 610 distinct request IDs and 610 distinct donation IDs, paired one-to-one. This source pairing does not prove that a donation was approved or actually allocated; the sample includes requests in different decision states. The junction table represents the recorded request-donation association, while request status determines whether fulfilment may proceed. The design supports multiple matches in the operational system.
4. An administrator may be unassigned while a request is awaiting review.
6. Record_Status is assigned to DONATION as the lifecycle state of a donation listing. In the supplied rows, Active is associated with Available or Collected donations in most cases, while Archived is associated with Expired or Unavailable donations. Deactivated is less consistent, so this remains a documented business assumption to validate with the lecturer or business rules. Availability_Status remains a separate attribute describing the food's availability.

## Normalization result

The design separates donor, organization, administrator, food item and category details; resolves the request-donation many-to-many relationship; and removes partial and transitive dependencies. The source Dietary_Tags field is intentionally excluded from the current system scope because dietary filtering is not required for the core donation/request workflow. The full step-by-step evidence is in [normalization.md](normalization.md).

## Implementation boundary

This is a logical design. Phase IV will add Oracle data types and sizes, physical constraints, delete rules, indexes, views, staging and loading scripts. Dietary_Tags remains in the raw source file for traceability but will not be loaded into the eight-table operational schema. The current CSV must be cleaned and validated during Phase IV, not altered during Phase II.
