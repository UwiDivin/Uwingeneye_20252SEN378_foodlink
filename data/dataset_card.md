# FoodLink Food Donation Dataset Card

## Dataset identity

- **Dataset name:** FoodLink Food Donation and Request Dataset
- **File name:** `foodlink_food_donation_data.csv`
- **Repository location:** `data/raw/foodlink_food_donation_data.csv`
- **Source:** Synthetic demonstration dataset supplied for the FoodLink Rwanda capstone on 8 December 2026.
- **External source link:** None. This is not a downloaded third-party dataset.
- **Licence:** No third-party licence applies. It is supplied for this academic demonstration; do not represent it as real operational data.
- **Format:** CSV
- **File size:** 303,345 bytes (about 296.2 KiB)
- **Rows:** 650, including 40 exact duplicate rows
- **Columns:** 35
- **Distinct request IDs:** 610
- **Distinct donation IDs:** 610
- **Date collected:** Not applicable; this is synthetic demonstration data, not field-collected data.
- **Date received:** 8 December 2026
- **GitHub raw-file upload:** Uploaded to `data/raw/foodlink_food_donation_data.csv` on the `main` branch.
- **What one row represents:** One request paired with one donation record, with donor, recipient organization, administrator, food, decision and collection information.

## Dataset scope and limitations

The dataset models a FoodLink-style workflow: donors offer food, community organizations submit requests, administrators approve or reject requests, and collection is tracked. It is **synthetic demonstration data**, not field-collected records from Rwanda. Names, organizations, contact details and locations are sample values. Email addresses use example domains, phone numbers use the +1-555 pattern, and district labels such as Westfield, Eastbrook and Southgate are not Rwandan districts. Therefore, this dataset cannot be presented as evidence of actual food donations in Rwanda.

The source CSV is retained unchanged for Phase II. The 40 exact duplicate rows are reported, not removed; investigation and cleaning are reserved for Phase IV. The personal/contact-like fields are synthetic examples rather than verified personal data.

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
| Non-numeric quantity values | 0 |
| Leading/trailing whitespace in checked ID, status, unit, category and food-name fields | 0 |

### Missing values by field

| Field | Missing values |
|---|---:|
| Decision_Date | 111 |
| Rejection_Reason | 485 |
| Feedback_Message | 111 |
| Pickup_Date | 276 |
| Collection_Status | 276 |
| All other 30 fields | 0 |

These missing values are not automatically errors. For example, pending requests may not yet have decision dates or feedback. Rejection reasons are absent for approved and pending requests. Pickup and collection fields may be absent when no collection has occurred. Phase IV should validate these status-dependent rules before loading.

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
- Each donor ID, organization ID and administrator ID maps consistently to one set of descriptive attributes in this file. Each food-item name maps to one category in this file.

### Text and format checks

- The checked identifier, status, unit, category and food-name fields have no leading or trailing whitespace.
- The observed controlled values use consistent capitalization (for example, `Pending`, `Approved` and `Rejected`). This check does not prove that every free-text name is spelled correctly.
- Donor, organization, food-item and administrator names have no case-only or leading/trailing-space variants when compared after trimming and converting to lowercase. This check does not detect all possible spelling mistakes.
- The CSV header begins with a UTF-8 byte-order mark (BOM). Keep the raw file unchanged in Phase II; account for the BOM when reading the first header in a loading script.

### Date and quantity checks

- All non-empty Quantity values are numeric.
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
6. Convert date strings to Oracle DATE values and quantity values to an appropriate numeric type during loading.

**Important:** No rows have been removed and no source values have been cleaned for this Phase II assessment.
