# FoodLink Operational Reference Dataset Card

- **Name:** Food Bank Inventory and Distributions Dataset
- **Publisher:** Database Sample
- **Dataset page:** https://databasesample.com/datasets/food-bank-inventory-and-distributions-dataset
- **Licence:** CC0 1.0 Public Domain (as stated by the publisher)
- **Format:** CSV, one file per table
- **Total records:** 1,434 across six tables
- **Tables:** agencies (10), donors (30), donations (196), items (16), lots (396), allocations (786)
- **Purpose:** Sample operational data for donor, donation, food-item, inventory-lot, partner-agency and allocation workflows.
- **Provenance:** Synthetic/generated sample records. Not actual transactions and not Rwanda-specific.
- **Missing FoodLink requirement:** No dedicated community food-request table. FoodLink's FOOD_REQUESTS table is a project-specific extension and must use clearly labelled test data unless real records are collected.

## CSV files

Download base:
`https://database-sample-website.s3.eu-north-1.amazonaws.com/datasets/food-bank-inventory-and-distributions-dataset/v1/csv/`

- `agencies.csv`
- `donors.csv`
- `donations.csv`
- `items.csv`
- `lots.csv`
- `allocations.csv`

## Suitability for FoodLink Rwanda

This dataset is more directly related to FoodLink's operational activities than the Rwanda Seasonal Agricultural Survey because it contains donations, donors, inventory and allocations. However, it is only a reference/sample dataset. It must not be described as actual Rwandan donation or community-request data.

The Rwanda Seasonal Agricultural Survey 2024 remains documented separately for the Phase II agricultural data sourcing and normalization exercise. See `docs/design/normalization.md`.

See `docs/design/foodlink_operational_schema.md` for the proposed FoodLink operational schema, table relationships, normalization rationale and limitations.
