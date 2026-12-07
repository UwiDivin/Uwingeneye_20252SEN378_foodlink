# FoodLink Rwanda – Community Food Rescue and Redistribution System

**Student Name:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Domain:** Logistics and Supply Chain Management  
**Innovation:** User Interface – Python Streamlit

## 1. Problem Statement

Food waste is a challenge that affects food security and resource management. Restaurants, bakeries, shops and markets may have surplus food that is still safe for consumption, while some community organizations struggle to access sufficient food for the people they support.

FoodLink Rwanda aims to address this problem by connecting food donors with organizations that can redistribute surplus food.

## 2. Project Objectives

### Main Objective
To develop an Oracle database system that facilitates the management and redistribution of surplus food in Rwanda.

### Specific Objectives
- To register food donors and community organizations.
- To manage surplus food donations and inventory.
- To manage food requests and approvals.
- To track food collection and distribution.
- To reduce food waste and support food redistribution.

## 3. Data Sources

- **Rwanda Seasonal Agricultural Survey 2024, Season C – Crop Production:** used for the Phase II data sourcing and normalization exercise. The dataset describes agricultural plot and crop-production information; it is not a direct record of FoodLink donations or recipient requests.
- **FAO Food Loss and Waste Database:** research source for understanding food loss and waste.
- **Additional operational records:** donor, donation, organization, request and distribution records will be needed to represent FoodLink's actual operations.

See the [dataset card](data/dataset_card.md) and [research log](docs/research/research_log.md) for source details.

## 4. Planned Operational Database Tables

- DONORS
- ORGANIZATIONS
- FOOD_CATEGORIES
- FOOD_ITEMS
- DONATIONS
- FOOD_REQUESTS
- DISTRIBUTIONS

**Design note:** The Phase II normalization documents currently describe a separate nine-table model based on the agricultural survey. Before physical database implementation, the project must clearly state whether those nine tables are a research/staging dataset or the actual operational FoodLink schema, and ensure the final Oracle design matches the approved project scope.

## 5. Planned PL/SQL Features

- Procedures for registering donations and processing requests.
- Functions for calculating available food quantities.
- Cursors for generating distribution reports.
- Packages for organizing business operations.
- Triggers for enforcing business rules.
- Exception handling for invalid transactions.
- Audit logs for tracking database activities.

## 6. Planned Innovation

A web-based interactive application developed using Python Streamlit and connected to Oracle 21c.

The application will provide donation management, inventory tracking, food request processing, distribution monitoring and expiry notifications.

## 7. Technologies

- Oracle Database 21c
- PL/SQL
- Python
- Streamlit
- Git and GitHub

## 8. Business Process Modelling

### Process Description
Food Request Management explains how community organizations check available food, submit food requests, and receive approval or rejection feedback through FoodLink Rwanda.

### Modelling Tool
draw.io (diagrams.net)

### Business Process Diagram
[View the published business process diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&highlight=0000ff&edit=_blank&layers=1&nav=1&dark=auto#G1P3N2LNxpyAOMClsMVGoV8N-mAbsGC6k3)

[Download the business process diagram (PDF)](business_process/business_process_diagram.pdf)

[View the business process explanation (PDF)](business_process/business_process_explanation.pdf)

## 9. Phase II – Data Sourcing and Normalization

The Phase II documents organize the Rwanda Seasonal Agricultural Survey 2024, Season C dataset into nine related tables.

- [Dataset card](data/dataset_card.md)
- [Normalization report](docs/design/normalization.md)
- [Data mapping](docs/design/data_mapping.md)
- [Data dictionary](docs/design/data_dictionary.md)
- [Logical ERD](docs/design/erd.png)

The agricultural survey supports research and data-normalization practice. It should not be described as FoodLink's live donation data.

## 10. References

Research sources and findings are documented in [the research log](docs/research/research_log.md).
