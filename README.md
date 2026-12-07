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

- **Rwanda Seasonal Agricultural Survey 2024, Season C – Crop Production:** retained as the Phase II agricultural data sourcing and normalization exercise. It describes crop production, not FoodLink donation transactions or community requests.
- **Food Bank Inventory and Distributions Dataset:** selected as the operational reference dataset because it contains donors, donations, food items, inventory lots, partner agencies and allocations. Its records are synthetic and not Rwanda-specific.
- **FoodLink FOOD_REQUESTS records:** this is a project-specific extension because the selected reference dataset does not contain a community-request table. Demonstration records must be clearly labelled as synthetic test data unless real records are collected.

See the [agricultural dataset card](data/dataset_card.md), [operational dataset card](data/foodlink_operational_dataset_card.md), and [research log](docs/research/research_log.md) for source details.

## 4. Operational Database Design

The FoodLink operational design is documented separately in [FoodLink operational schema](docs/design/foodlink_operational_schema.md). It proposes seven tables: DONORS, ORGANIZATIONS, FOOD_ITEMS, DONATIONS, INVENTORY_LOTS, FOOD_REQUESTS and DISTRIBUTIONS.

The reference dataset supplies synthetic donor, donation, item, lot, agency and allocation records. FOOD_REQUESTS is added for the FoodLink workflow and requires clearly labelled test data or real records collected from participating organizations. The operational schema must be checked against the actual CSV headers and the lecturer's requirements before Oracle import or implementation.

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

The Phase II documents organize the Rwanda Seasonal Agricultural Survey 2024, Season C dataset into nine related agricultural-survey tables. This work is retained as the agricultural data sourcing and normalization exercise; it is not FoodLink's operational donation database.

- [Agricultural dataset card](data/dataset_card.md)
- [Agricultural normalization report](docs/design/normalization.md)
- [Agricultural data mapping](docs/design/data_mapping.md)
- [Agricultural data dictionary](docs/design/data_dictionary.md)
- [Agricultural logical ERD](docs/design/erd.png)

The operational reference dataset and FoodLink schema are documented separately:

- [Operational dataset card](data/foodlink_operational_dataset_card.md)
- [FoodLink operational schema and 3NF rationale](docs/design/foodlink_operational_schema.md)

## 10. References

Research sources and findings are documented in [the research log](docs/research/research_log.md).
