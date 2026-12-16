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

The following features are implemented in the repository's `app.py` and the user has confirmed that the dashboard opens with all six tabs visible:
- Oracle database connection.
- Overview counts for donors, community organizations, food items, donations and requests.
- Browsing the eight operational tables.
- Donation registration form.
- Donation availability and record-status update form.
- Community request review and decision form.
- Donation analytics grouped by availability status.
- Expiry alerts for active, available donations that have expired or are due to expire within seven days.
- Allocation Tracking tab to display request-to-donation allocations, pickup dates and collection statuses. The tab currently shows the empty-state message because no allocation records have been entered in `REQUEST_DONATION`.

The user has confirmed that the Oracle connection works and that analytics and expiry alerts work against the connected database. The donation registration, donation update and request-review write operations have not yet been fully demonstrated end to end. The dashboard does not remove or bypass the database's existing PL/SQL rules.

## 4. Data pipeline

The data pipeline is documented in [Data Pipeline Diagram](design/data_pipeline.md). It shows the movement from source CSV data through staging, cleaning and normalization into the operational Oracle tables, then to database views and the Streamlit dashboard.

## 5. Security verification status

The user checked the database role/privilege and trigger information. The user also confirmed that audit-log queries returned records, including records with a DENIED result.

A DML attempt against `FOOD_REQUEST` returned:

```text
ORA-20094: Changes to FOOD_REQUEST are blocked today. DML is allowed only on weekends that are not public holidays.
```

This confirms that the restricted-day rule blocked that attempted change.

The SQL injection test script (`plsql/tests/09_test_sql_injection.sql`) was attempted. Its execution output showed that the update was blocked by the same `ORA-20094` date rule. The user considers the SQL injection protection verified, but the captured output does not show the script reaching its injection-string assertion. Therefore, this report records the user's confirmation separately from the execution evidence; the script's successful assertion is not independently demonstrated by that output.

## 6. Remaining work

- Complete end-to-end testing of donation registration, donation updates and request review through the dashboard on a permitted DML day.
- Add allocation records in a suitable test scenario if populated allocation tracking evidence is required.
- Capture final screenshots of the dashboard and actual database outputs, hiding credentials and sensitive information.
- If required, rerun the SQL injection test on a permitted DML day so its assertion output can be captured.
- SQL Trace/TKPROF performance testing remains optional and has not been executed.

## 7. Current status

The dashboard has been opened successfully and all six tabs are visible. Oracle connectivity, analytics and expiry alerts have been confirmed by the user. The application source (`app.py`) and dependencies (`requirements.txt`) are committed in the repository root. Audit-log records, including denied records, were retrieved. The restricted-day rule blocked an attempted FOOD_REQUEST change. The SQL injection test was attempted but its execution was blocked by the date rule before the injection assertion could be confirmed. Full end-to-end testing of all dashboard write operations and final evidence capture remain outstanding.

This report distinguishes user-confirmed functionality from tests whose execution output has not yet demonstrated a complete pass.


## Dashboard operation improvements

The dashboard source has been updated to use controlled PL/SQL procedures for donation registration, donation status changes, and request review. Allocation Tracking now includes forms to assign an eligible donation to an approved request and update its collection status.

Two supporting procedures were added:
- `PR_UPDATE_DONATION_STATUS`
- `PR_UPDATE_COLLECTION_STATUS`

The assignment procedure now checks that a donation has not already been allocated to another request. The application role grant script was extended with the read-only table privileges and procedure execution privileges needed by the dashboard.

**Deployment and verification status:** These code and SQL changes are committed to GitHub, but the new procedures and grants still need to be run in the user's Oracle PDB. The updated dashboard must then be launched and tested locally. No claim is made that the new operations have already passed live database testing.
