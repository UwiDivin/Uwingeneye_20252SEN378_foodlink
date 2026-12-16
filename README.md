# FoodLink Rwanda

**Project:** Food Waste Reduction and Redistribution Management System  
**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Academic year:** 2026–2027

## About the project

FoodLink Rwanda is a database system designed to connect food donors, such as restaurants, bakeries and shops, with community organizations that need food. It records donors, food donations, community requests, request decisions and food collections.

## How the system works

1. A donor's available food donation is recorded.
2. A community organization submits a food request.
3. An administrator reviews the request and records the decision.
4. Donations can be associated with requests.
5. Collection details and statuses are recorded.

[View the business process diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&edit=_blank&layers=1&nav=1&dark=auto#G1P3N2LNxpyAOMClsMVGoV8N-mAbsGC6k3)

## Project documentation

- [Dataset information](data/dataset_card.md)
- [Normalization report](docs/design/normalization.md)
- [Data mapping](docs/design/data_mapping.md)
- [Data dictionary](docs/design/data_dictionary.md)
- [Entity Relationship Diagram (PNG)](docs/design/foodlink_erd_bw.png)
- [Logical schema](docs/design/foodlink_logical_schema.md)

The project dataset contains 650 sample rows and 35 columns. It is synthetic demonstration data, not data collected from real Rwandan donations. The original CSV is kept unchanged, and data cleaning is handled in the database workflow.

## Oracle database implementation

The database was implemented using Oracle Database 21c. The work includes:
- Creating the operational tables and constraints.
- Creating indexes and views.
- Loading raw data into staging.
- Cleaning and transferring data into operational tables.
- Testing referential actions and validating the loaded data.

SQL scripts are organized under the `database/` folder. Demonstration queries are in [queries](queries/), and SQL Developer evidence is in [screenshots](screenshots/).

## Phase VI – PL/SQL rules, auditing and security

Phase VI adds database rules and controls to help protect FoodLink data. The implementation includes:
- A function that checks whether a date is a restricted working day, including public holidays.
- Simple triggers and a compound trigger that enforce the DML rules.
- An audit procedure and audit log for recording allowed and denied DML attempts.
- A database role for controlling access.

The related PL/SQL scripts are documented in [the trigger run-order guide](plsql/triggers/README.md). The COMMUNITY_ORGANIZATION trigger is stored as [05_trg_comm_org_rules.sql](plsql/triggers/05_trg_comm_org_rules.sql) (the filename uses the shorter `comm_org` form). The security role script is in [database/ddl](database/ddl/), and the holiday and audit queries are in [queries](queries/).

The [Phase VI report](docs/phase6_report.md) explains the implementation and testing. The user has confirmed that audit-log queries returned records, including DENIED entries, and that a FOOD_REQUEST change was blocked by the restricted-day rule with ORA-20094. SQL Trace/TKPROF has not been executed, so no performance measurements are claimed. The SQL injection test was attempted, but the captured execution was blocked by the restricted-day rule before its injection assertion could be confirmed. See the [security demonstration guide](docs/security_demo_guide.md) for the precise status.

## Tools used

- Oracle Database 21c
- SQL Developer and SQL*Plus
- SQL and PL/SQL
- Python
- Streamlit
- python-oracledb
- Pandas
- Git and GitHub

## Reference

This project was also consulted for general reference: [Food Donation App](https://github.com/anuradha-menon/Food_Donation_App). It is not the source of the project's dataset.

## Phase VII – Interactive dashboard and data pipeline

The project includes a local Python Streamlit dashboard connected to the Oracle Database 21c FoodLink PDB. Its six tabs provide database overview statistics, record browsing, donation registration and updates, community request review, donation analytics, food expiry alerts, and allocation tracking for request-to-donation assignments and collection status.

- [Phase VII progress report](docs/phase7_progress_report.md)
- [Data pipeline diagram](docs/design/data_pipeline.md)
- [Security demonstration guide](docs/security_demo_guide.md)
- [Dashboard source code](app.py)

The user has confirmed that the dashboard opens, the Oracle connection works, all six tabs are visible, and analytics and expiry alerts work. The Allocation Tracking tab is present but has no rows because no allocation records have been entered. The application source (`app.py`) and dependencies (`requirements.txt`) are committed in the repository root.

Full end-to-end testing of donation registration, donation updates and request review, plus final evidence screenshots, remain outstanding. The dashboard does not bypass the database's PL/SQL restrictions or access controls.

### Running the dashboard locally

1. Install Python on the computer.
2. Open a terminal in the dashboard application folder.
3. Install the required packages:

   ```bash
   python -m pip install -r requirements.txt
   ```

4. Start the dashboard:

   ```bash
   python -m streamlit run app.py
   ```

5. Enter the Oracle connection details in the dashboard when prompted. Do not store database passwords in the source code or commit them to GitHub.

The dashboard source file (`app.py`) must be present in the application folder before these commands can run.


### Applying the Phase VII dashboard procedures

Before using the updated dashboard with a dedicated application account, run the following SQL scripts as the FoodLink schema owner:

1. `plsql/procedures/04_pr_update_donation_status.sql`
2. `plsql/procedures/05_pr_update_collection_status.sql`
3. `database/ddl/07_phase7_dashboard_grants.sql`

The grant script assumes `FOODLINK_APP_ROLE` already exists. Grant that role to the intended dashboard account separately. The dashboard uses SELECT access for reading records and PL/SQL procedures for controlled write operations.
