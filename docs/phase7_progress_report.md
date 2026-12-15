# FoodLink Rwanda – Phase VII Progress Report

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I  
**Course:** INSY 8311 – Database Development with PL/SQL

## 1. Purpose of this phase

Phase VII adds an interactive application to demonstrate the FoodLink database in use. The selected innovation is the FoodLink Smart Redistribution Dashboard, built with Python Streamlit and connected to the Oracle Database 21c PDB.

## 2. Application design

The dashboard uses:
- **Streamlit** for the user interface.
- **Python oracledb** to connect to Oracle.
- **Pandas** to display query results in tables and prepare CSV reports.
- **Oracle Database 21c** as the source of operational data.

The dashboard connects to the FoodLink PDB using the service name configured in the application. Database credentials are entered by the user at runtime and kept in the Streamlit session state; they are not written into the source code.

## 3. Implemented dashboard features

The following features have been implemented in the local application and confirmed working by opening the dashboard:
- Oracle database connection.
- Overview counts for donors, community organizations, food items, donations and requests.
- Browsing the eight operational tables.
- Donation registration form.
- Donation availability and record-status update form.
- Community request review and decision form.
- Donation analytics grouped by availability status.
- Expiry alerts for active, available donations that have expired or are due to expire within seven days.

The donation registration and update forms are subject to the database's existing PL/SQL rules. The dashboard does not remove or bypass those rules.

## 4. Remaining implementation and verification

The following work is not yet complete:
- Add the Allocation Tracking tab using REQUEST_DONATION, FOOD_REQUEST, DONATION and related tables.
- Test allocation tracking against the actual PDB data.
- Complete a full end-to-end demonstration of all dashboard features.
- Add the final application source file to the repository after the local version is finalized.
- Demonstrate the database security controls during the project demonstration.

The allocation feature is planned as a read-only view first. Any later changes to collection status or pickup dates must respect the database's existing security rules.

## 5. Data pipeline

The data pipeline is documented in [Data Pipeline Diagram](design/data_pipeline.md). It shows the movement from source CSV data through staging, cleaning and normalization into the operational Oracle tables, then to database views and the Streamlit dashboard.

## 6. Security demonstration plan

The database security demonstration should use the existing FOODLINK_APP_ROLE and approved program units. It should show that the application account is not given unrestricted direct DML access to operational tables, and that database rules and audit logging remain active.

The demonstration must use the actual configured database accounts and privileges. Do not claim a privilege test or a denied-operation result unless it has been run and the result has been captured.

## 7. Current status

The dashboard's analytics and expiry-alert sections have been confirmed working against the connected Oracle database. Allocation tracking, the full end-to-end test, the repository copy of the final application source, and the live security demonstration remain pending.

This report records the current implementation status and does not claim that pending tasks have been completed.
