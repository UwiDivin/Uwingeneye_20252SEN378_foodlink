# FoodLink Rwanda

**Project:** Food Waste Reduction and Redistribution Management System  
**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic year:** 2026–2027

## About the project

I am developing FoodLink Rwanda to help connect food donors, such as restaurants, bakeries and shops, with community organizations that need food. The system keeps records of donors, available food, requests and food collections.

## How the system works

1. A donor records food that is available for donation.
2. A community organization sends a food request.
3. An administrator checks the request and records the decision.
4. Available donations can be linked to approved requests.
5. The collection details are recorded.

[View the business process diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&edit=_blank&layers=1&nav=1&dark=auto#G1P3N2LNxpyAOMClsMVGoV8N-mAbsGC6k3)

## Project work

### Phase II – Data and database design

- [Dataset information](data/dataset_card.md)
- [Normalization report](docs/design/normalization.md)
- [Data mapping](docs/design/data_mapping.md)
- [Data dictionary](docs/design/data_dictionary.md)
- [ERD](docs/design/erd.md)
- [ERD source file](docs/design/erd.mmd)\n- [ERD explanation and diagram](docs/design/erd.md)
- [Logical schema](docs/design/foodlink_logical_schema.md)

The CSV used for the project has 650 rows and 35 columns. It is sample data created for demonstrating the database work; it is not data collected from real Rwandan donations. I kept the original CSV unchanged and did the cleaning during Phase IV.

### Phase IV – Oracle database

The database was implemented in Oracle 21c. This phase includes table creation, constraints, indexes, views, staging and cleaning data, loading the operational tables, and testing the database.

The SQL scripts are in the `database/` folder. I also added some queries in `queries/` to demonstrate the views, joins, grouping, subqueries and index execution plans. The screenshots folder contains my SQL Developer evidence.

## Tools used

- Oracle Database 21c
- SQL Developer and SQL*Plus
- SQL and PL/SQL
- Python
- Git and GitHub

## Note about the data

The CSV is only for testing and demonstrating the project. Its contact details and some location values are fictional or do not represent verified Rwandan records, so I will not present it as real collected data.

## Related reference

I also looked at this food donation project for reference: https://github.com/anuradha-menon/Food_Donation_App. It is not the source of my CSV.
