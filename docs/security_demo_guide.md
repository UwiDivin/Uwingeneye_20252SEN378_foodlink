# FoodLink Rwanda – Security Demonstration Guide

This guide combines the planned security demonstration with the results reported so far. It distinguishes checks the user has confirmed from tests whose captured output did not reach a complete assertion.

## Demonstration objective

Show that FoodLink uses database-side controls rather than relying only on the dashboard to protect data. The demonstration should cover:
- The FOODLINK_APP_ROLE role.
- Approved EXECUTE privileges on the program units granted to that role.
- The actual privileges of the application account, including whether it has any direct INSERT, UPDATE or DELETE grants on operational tables. The role script itself grants EXECUTE on approved program units; the account's complete effective privileges must be checked separately.
- The PL/SQL date rules and audit logging.
- SQL injection protection, using the existing test script and its actual output.

## Results recorded so far

| Check | Current result | Evidence / qualification |
|---|---|---|
| Role, privilege and trigger inspection | Checked by user | The user reported completing the inspection; exact query output was not provided in this guide. |
| Audit log | Verified by user | Audit-log query returned records. |
| Denied audit records | Verified by user | Query filtered to DENIED returned records. This confirms denied entries exist in the log; it does not by itself identify which specific test created them. |
| Restricted-day DML rule | Verified | An attempted FOOD_REQUEST change returned ORA-20094 and the message that changes are allowed only on weekends that are not public holidays. |
| SQL injection protection | User-confirmed; execution evidence incomplete | The user considers the protection verified. The attempted test script was blocked by ORA-20094 before its injection-string assertion could be confirmed in the captured output. |
| SQL Trace/TKPROF | Not executed | No performance measurements are claimed. |

## Before the demonstration

1. Connect to the correct FoodLink PDB.
2. Confirm which Oracle account is being used for the demonstration.
3. Review the existing role-creation and grant script in `database/ddl/`.
4. Use the exact program-unit names and privileges in that script. Do not assume a procedure or function name that is not present in the database.
5. Do not share database passwords or place them in screenshots, source files or the presentation.

## Suggested demonstration sequence

### 1. Show the role and its purpose

Explain that FOODLINK_APP_ROLE is intended to give the application account only the permissions required to use approved database program units. The Phase VI implementation report records that the role was created and tested.

### 2. Show the granted privileges

Using an account with permission to inspect role grants, display the privileges assigned to FOODLINK_APP_ROLE. Confirm that the EXECUTE grants match the actual role script.

### 3. Explain least privilege

Show that the intended application account should not receive unrestricted direct INSERT, UPDATE or DELETE privileges on the operational tables. Explain that approved program units provide the controlled route for permitted actions.

If the current application account has different grants, report what the database actually shows. Do not claim that direct DML is blocked unless the privilege check has confirmed it.

### 4. Explain the date rule and audit log

Show how the restricted-day function and triggers enforce the date rule, and how the autonomous audit procedure can retain a denied-attempt record. The recorded FOOD_REQUEST attempt was blocked with ORA-20094. The user also confirmed that audit-log and DENIED-result queries returned records.

### 5. Explain SQL injection protection accurately

The existing test is `plsql/tests/09_test_sql_injection.sql`. The user considers the protection verified, but the recorded attempt was blocked by the restricted-day rule before the injection-string assertion was shown. If a complete test output is required, run the script on a permitted weekend that is not a registered public holiday and capture its PASS/FAIL output. Do not disable triggers or remove restrictions to force the test.

### 6. Show the dashboard connection

Demonstrate that the Streamlit dashboard connects to the Oracle PDB and reads the operational records. Explain that dashboard write operations remain subject to Oracle constraints, triggers and privileges.

## Evidence to capture

Capture screenshots only after each query or test has actually run:
- The connected PDB and demonstration account (hide sensitive information).
- FOODLINK_APP_ROLE and its actual granted privileges.
- The relevant PL/SQL function/trigger status.
- Audit-log rows, including a DENIED result.
- The ORA-20094 restricted-day result.
- The SQL injection script's complete output if it is successfully rerun.
- The dashboard connected to the database and its six tabs.

## Reporting rules

- Distinguish existing Phase VI tests from any new demonstration.
- Do not claim a successful SQL injection assertion, privilege test or denied-operation test without the actual output.
- Do not expose passwords, private connection details or sensitive personal data in evidence.


## Phase VII dashboard procedure controls

The updated dashboard source now routes write operations through these PL/SQL procedures rather than issuing direct table INSERT/UPDATE statements:
- `PR_REGISTER_DONATION` – register a donation.
- `PR_UPDATE_DONATION_STATUS` – change donation availability and record status.
- `PR_REVIEW_REQUEST` – approve or reject a pending community request.
- `PR_ASSIGN_DONATION` – allocate an eligible donation to an approved request.
- `PR_UPDATE_COLLECTION_STATUS` – update the allocation's collection progress.

The assignment procedure also checks that a donation has not already been assigned to another request.

For a fresh deployment of the Phase VII additions, run the following as the FoodLink schema owner, in this order:
1. `plsql/procedures/03_pr_assign_donation.sql` (updated assignment validation).
2. `plsql/procedures/04_pr_update_donation_status.sql`.
3. `plsql/procedures/05_pr_update_collection_status.sql`.
4. `database/ddl/07_phase7_dashboard_grants.sql`.

The new grant script assumes `FOODLINK_APP_ROLE` already exists; it does not recreate the role. It grants SELECT on the tables read by the dashboard and EXECUTE on the approved procedures and functions. It does not grant direct INSERT, UPDATE or DELETE on the operational tables.

**Important:** The GitHub source changes are committed, but the SQL additions still require execution in the local Oracle PDB. The updated dashboard operations have not yet been live-tested against that PDB.
