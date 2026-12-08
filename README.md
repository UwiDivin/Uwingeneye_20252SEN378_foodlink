# FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic year:** 2026–2027

## Project purpose

FoodLink Rwanda is designed to connect food donors such as restaurants, bakeries, shops and markets with community organizations that need surplus food. The system supports donor registration, donation records, food requests, request decisions, matching and collection tracking.

## Phase II – Data Sourcing, Normalization and Logical Design

Phase II now uses the FoodLink food donation dataset rather than the unrelated Rwanda crop-production survey or the rejected food-bank sample.

- [Dataset card and quality assessment](data/dataset_card.md)
- [Normalization report (UNF → 1NF → 2NF → 3NF)](docs/design/normalization.md)
- [Raw-to-3NF field mapping](docs/design/data_mapping.md)
- [Logical data dictionary](docs/design/data_dictionary.md)
- [Logical ERD (rendered in GitHub)](docs/design/erd.md)\n- [Editable ERD source (Mermaid)](docs/design/erd.mmd)
- [Logical schema overview](docs/design/foodlink_logical_schema.md)

**Raw dataset location:** `data/raw/foodlink_food_donation_data.csv`. The source CSV has 650 rows and 35 columns. It is synthetic demonstration data, not verified real Rwandan transactions. The dataset card records its quality issues. Phase II does not clean or delete the 40 duplicate rows; cleaning is reserved for Phase IV.

The uploaded CSV still needs to be placed at the raw-data path in the repository. The previous agricultural survey CSV and its Phase II documents have been retired from the active project.

## Business process

1. Food donors register surplus food.
2. Community organizations submit requests.
3. An administrator reviews each request and records its decision.
4. Approved requests are matched with available donations.
5. Collection is scheduled and tracked.

[View the business process diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&edit=_blank&layers=1&nav=1&dark=auto#G1P3N2LNxpyAOMClsMVGoV8N-mAbsGC6k3)

## Planned implementation

The logical design will be implemented in the existing Oracle 21c PDB during Phase IV. Phase V and VI will add PL/SQL procedures, functions, packages, cursors, triggers and auditing. The planned innovation layer is a Python Streamlit interface.

## Technology

- Oracle Database 21c and PL/SQL
- SQL Developer / SQL*Plus
- Python and Streamlit
- Git and GitHub

## Data limitations

The current CSV is synthetic. It contains fictional-looking contact details, +1 phone numbers and district names that are not Rwanda's districts. It is suitable for demonstrating database design and loading workflows only. It must not be presented as field-collected Rwandan data.

## Related dataset reference

Food donation dataset reference repository: https://github.com/anuradha-menon/Food_Donation_App

This repository is listed as a related reference only; it is not the source of the current FoodLink CSV.
