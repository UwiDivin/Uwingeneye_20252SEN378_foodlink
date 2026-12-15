# FoodLink Rwanda – Security Demonstration Guide

This guide is a plan for demonstrating the database security work already documented in the Phase VI report. It is not a record that a new security test has been executed.

## Demonstration objective

Show that FoodLink uses database-side controls rather than relying only on the dashboard to protect data. The demonstration should cover:
- The FOODLINK_APP_ROLE role.
- Approved EXECUTE privileges on the program units granted to that role.
- The actual privileges of the application account, including whether it has any direct INSERT, UPDATE or DELETE grants on operational tables. The role script itself grants EXECUTE on approved program units; the account's complete effective privileges must be checked separately.
- The PL/SQL date rules and audit logging.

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

Use the existing Phase VI report and SQL scripts to explain how the restricted-day function and triggers enforce the date rule, and how the autonomous audit procedure can retain a denied-attempt record.

If performing a live test, use the existing approved test scripts and a suitable test environment. Do not disable triggers or remove restrictions to make the demonstration pass.

### 5. Show the dashboard connection

Demonstrate that the Streamlit dashboard connects to the Oracle PDB and reads the operational records. Explain that dashboard write operations are still subject to Oracle constraints, triggers and privileges.

## Evidence to capture

Capture screenshots only after each query or test has actually run:
- The connected PDB and demonstration account (hide sensitive information).
- FOODLINK_APP_ROLE and its actual granted privileges.
- The relevant PL/SQL function/trigger status.
- A real audit-log result from an executed test.
- The dashboard connected to the database.

## Reporting rules

- Distinguish existing Phase VI tests from any new demonstration.
- Do not claim a successful denied-DML test, privilege test or audit result without the actual output.
- Do not expose passwords, private connection details or sensitive personal data in evidence.
