# FoodLink Rwanda Operational Database – Dataset and 3NF Design

## 1. Purpose

This document defines the operational database model for FoodLink Rwanda. It is separate from the Rwanda Seasonal Agricultural Survey normalization exercise documented in `normalization.md`.

FoodLink manages food donors, surplus-food donations, inventory, community organizations, food requests and distributions. The operational model must represent those activities directly.

## 2. Selected reference dataset

**Dataset:** Food Bank Inventory and Distributions Dataset  
**Publisher:** Database Sample  
**Dataset page:** https://databasesample.com/datasets/food-bank-inventory-and-distributions-dataset  
**Licence:** CC0 1.0 Public Domain (as stated on the dataset page)  
**Format:** Six CSV files, with 1,434 rows in total.

| CSV table | Rows | Purpose |
|---|---:|---|
| agencies.csv | 10 | Food-bank partner agencies |
| donors.csv | 30 | Food donors |
| donations.csv | 196 | Donation records |
| items.csv | 16 | Food item catalogue |
| lots.csv | 396 | Inventory lots and expiry information |
| allocations.csv | 786 | Quantities allocated to agencies |

The dataset page provides the CSV files and describes the records as generated sample data. **These are synthetic records, not real Rwanda restaurant donations or real community requests.** They are suitable for database development, SQL practice and demonstrations, but must never be presented as actual field-collected records.

CSV download base:
`https://database-sample-website.s3.eu-north-1.amazonaws.com/datasets/food-bank-inventory-and-distributions-dataset/v1/csv/`

Files: `agencies.csv`, `donors.csv`, `donations.csv`, `items.csv`, `lots.csv`, `allocations.csv`.

## 3. How it fits FoodLink Rwanda

The reference dataset is a closer operational match than the NISR crop-production survey because it includes donors, donations, food items, inventory lots, partner agencies and allocations. It does not contain a community food-request table and is not Rwanda-specific.

FoodLink will therefore use the six reference CSVs as sample operational data where their fields match. A `FOOD_REQUESTS` table is added as a project-specific extension to support the FoodLink request-and-approval process. Do not invent or claim that request rows came from the reference dataset; create clearly labelled test records for demonstrations.

The NISR Season C survey remains in the repository as the separate Phase II agricultural data sourcing and normalization exercise. It can support background research on Rwanda's agricultural context, but it is not the source of FoodLink donation transactions.

## 4. Proposed operational relational schema

The following seven tables form the proposed FoodLink operational schema. Names and columns are a logical design; confirm exact source column names and datatypes against the downloaded CSV headers before loading.

### DONORS
- `donor_id` – primary key
- `donor_name`
- `donor_type`
- `contact_email`
- `contact_phone`
- `location`

### ORGANIZATIONS
- `organization_id` – primary key
- `organization_name`
- `contact_email`
- `location`

This corresponds conceptually to the reference dataset's `agencies` table.

### FOOD_ITEMS
- `item_id` – primary key
- `item_name`
- `category`
- `unit_of_measure`

This corresponds to the reference dataset's `items` catalogue.

### DONATIONS
- `donation_id` – primary key
- `donor_id` – foreign key to DONORS
- `donation_date`
- `donation_status`

One donor can make many donations.

### INVENTORY_LOTS
- `lot_id` – primary key
- `donation_id` – foreign key to DONATIONS
- `item_id` – foreign key to FOOD_ITEMS
- `quantity_received`
- `quantity_available`
- `expiry_date`

A donation can contain multiple food-item lots. Each lot tracks its own expiry and available quantity. This is the operational equivalent of the reference dataset's lots linked to donations and items.

### FOOD_REQUESTS
- `request_id` – primary key
- `organization_id` – foreign key to ORGANIZATIONS
- `item_id` – foreign key to FOOD_ITEMS
- `quantity_requested`
- `request_date`
- `request_reason`
- `request_status`

This is a FoodLink-specific extension. Suggested statuses are PENDING, APPROVED and REJECTED. These values describe the proposed application workflow, not source-dataset values.

### DISTRIBUTIONS
- `distribution_id` – primary key
- `lot_id` – foreign key to INVENTORY_LOTS
- `organization_id` – foreign key to ORGANIZATIONS
- `request_id` – foreign key to FOOD_REQUESTS (nullable where a distribution is not linked to a formal request)
- `quantity_distributed`
- `distribution_date`

This corresponds conceptually to allocations in the reference dataset. The exact allocation-to-lot relationship must be checked against the CSV and dataset documentation before loading.

## 5. Relationships

- DONORS 1-to-many DONATIONS.
- DONATIONS 1-to-many INVENTORY_LOTS.
- FOOD_ITEMS 1-to-many INVENTORY_LOTS.
- ORGANIZATIONS 1-to-many FOOD_REQUESTS.
- FOOD_ITEMS 1-to-many FOOD_REQUESTS.
- INVENTORY_LOTS 1-to-many DISTRIBUTIONS.
- ORGANIZATIONS 1-to-many DISTRIBUTIONS.
- FOOD_REQUESTS 1-to-many DISTRIBUTIONS (subject to the chosen request-fulfilment rules).

## 6. Normalization rationale

The proposed design targets 3NF:

- **1NF:** Each column stores one atomic value; each table has a primary key; repeating food-item or allocation groups are represented as separate rows.
- **2NF:** Each non-key attribute depends on the whole primary key. The design uses single-column primary keys, and donation, donor, item, lot, request and organization facts are stored in their appropriate tables.
- **3NF:** Non-key attributes describe their table's key, the whole key and nothing but the key. Donor details are stored in DONORS, organization details in ORGANIZATIONS, item descriptions in FOOD_ITEMS, and donation-specific, request-specific and distribution-specific facts in their own tables.

This is a proposed logical design. A formal 3NF check must be confirmed against the actual CSV headers, functional dependencies, and final Oracle constraints before claiming that a loaded implementation is fully normalized.

## 7. Data provenance and limitations

1. The reference CSV records are synthetic sample data.
2. The reference dataset is not Rwanda-specific.
3. The reference dataset does not provide FoodLink's community-request workflow; FOOD_REQUESTS is a project extension.
4. Do not replace sample locations with Rwanda locations or rename organizations as real Rwandan entities unless verified data is collected.
5. For a Rwanda-focused demonstration, create a separate test dataset with fictional records clearly marked as test data, or collect consented records from actual participating donors and organizations.
6. Check the downloaded CSV headers and foreign-key values before writing Oracle import scripts. Do not assume the conceptual columns above exactly match source column names.

## 8. Presentation explanation

"We originally sourced the Rwanda Seasonal Agricultural Survey, which is useful for studying crop production and agricultural losses but does not record restaurant donations or community requests. To align the operational database with FoodLink, we selected a food-bank inventory and distribution sample dataset containing donors, donations, food items, inventory lots and allocations. Its records are synthetic and not from Rwanda. We add a FOOD_REQUESTS table for FoodLink's request workflow. The NISR dataset remains documented as a separate agricultural data-normalization exercise."

## 9. Source

Database Sample, Food Bank Inventory and Distributions Dataset: https://databasesample.com/datasets/food-bank-inventory-and-distributions-dataset
