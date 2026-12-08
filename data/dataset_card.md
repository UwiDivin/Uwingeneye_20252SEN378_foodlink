# FoodLink Food Donation Dataset Card

## Dataset identity

- **Dataset name:** FoodLink Food Donation and Request Dataset
- **File name:** `foodlink_food_donation_data.csv`
- **Repository location:** `data/raw/foodlink_food_donation_data.csv`
- **Source:** Synthetic demonstration dataset prepared for the FoodLink Rwanda capstone and supplied in this conversation on 8 December 2026.
- **External source link:** None. This is not a downloaded third-party dataset.
- **Licence:** No third-party licence applies. The dataset is supplied for this academic demonstration; do not represent it as real operational data.
- **Format:** CSV
- **File size:** 303,345 bytes (about 296.2 KiB)
- **Rows:** 650, including 40 exact duplicate rows
- **Columns:** 35
- **Distinct request IDs:** 610
- **Distinct donation IDs:** 610
- **Date collected:** Not applicable; this is synthetic demonstration data, not field-collected data.\n- **Date received:** 8 December 2026\n- **GitHub raw-file upload:** Pending; the target repository path is reserved, but the CSV itself is not yet present in GitHub.
- **What one row represents:** One request paired with one donation record, with donor, recipient organization, administrator, food, decision and collection information.

## Dataset scope and limitations

The dataset models a FoodLink-style workflow: donors offer food, community organizations submit requests, administrators approve or reject requests, and collection is tracked. It is synthetic demonstration data. The names and contact details are fictional-looking; email addresses use example domains and phone numbers use the +1-555 pattern. Districts such as Westfield, Eastbrook and Southgate are not Rwandan districts. Therefore, the dataset is **not evidence of actual donations in Rwanda** and should only be used to demonstrate data sourcing, normalization and database implementation.

The source CSV is retained without cleaning in Phase II. The 40 exact duplicate rows are reported here and will be investigated during Phase IV cleaning. Contact details in this dataset are fabricated examples rather than verified personal contact records.

## Data quality assessment (before cleaning)

| Check | Result |
|---|---:|
| Total rows | 650 |
| Total columns | 35 |
| Exact duplicate rows | 40 |
| Distinct rows after exact-duplicate comparison | 610 |
| Distinct Request_ID values | 610 |
| Distinct Donation_ID values | 610 |
| Rows containing at least one missing value | 650 |
| Missing cells | 1,259 of 22,750 |
| Invalid non-empty date strings | 0 |
| Quantity values less than or equal to zero | 0 |

### Missing values by field

| Field | Missing values |
|---|---:|
| Decision_Date | 111 |
| Rejection_Reason | 485 |
| Feedback_Message | 111 |
| Pickup_Date | 276 |
| Collection_Status | 276 |
| All other 30 fields | 0 |

These missing values are not automatically errors. For example, all 111 pending requests have no decision date or feedback yet. Rejection reasons are absent for approved and pending requests. Pickup and collection fields are absent for pending and rejected requests. Phase IV should still validate these rules before loading.

### Repeated values and domains

- Request_Status has 3 values: Pending, Approved and Rejected.
- Donor_Type has 7 values.
- Org_Type has 9 values.
- Food_Category has 8 values.
- Availability_Status has 4 values.
- Collection_Status has 3 non-null values.
- Record_Status has 3 values.
- Unit has 7 values.
- Dietary_Tags contains comma-separated lists in 453 rows. There are 8 distinct tags after splitting the list values.
- There are 40 donor IDs, 24 organization IDs, 5 administrator IDs and 28 food-item names.
- Each donor ID, organization ID and administrator ID maps consistently to one set of descriptive attributes in the supplied rows. Each food-item name maps to one category in this file.

### Date and quantity checks

- Request_Date values parse as dates; observed range: 6 January 2026 to 21 November 2026.
- Decision_Date has 111 missing values and no invalid non-empty date strings.
- Expiry_Date values parse as dates; observed range: 11 January 2026 to 14 October 2027.
- Pickup_Date has 276 missing values and no invalid non-empty date strings.
- No non-positive quantity values were found.
- No decision, expiry or pickup date earlier than the request date was found in the supplied data.

## Phase IV cleaning checklist (not performed in Phase II)

1. Investigate the 40 exact duplicate rows and document the removal rule.
2. Split the comma-separated Dietary_Tags values into tag records.
3. Validate status-dependent null rules and date relationships.
4. Check donor, organization, administrator and food-item identifiers before loading.
5. Confirm whether the sample's non-Rwandan districts and +1 phone formats should remain as clearly labelled synthetic test values or be replaced with Rwanda-specific demonstration values.
6. Convert date strings to Oracle DATE values and quantity strings/numbers to an appropriate numeric type during loading.

**Important:** No rows have been removed and no source values have been cleaned for this Phase II assessment.
