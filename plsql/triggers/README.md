# FoodLink Rwanda – Phase VI Triggers

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I

## Run order

Run these scripts in the FoodLink PDB, using the schema that owns the project tables:

1. database/ddl/05_phase6_audit_tables.sql
2. plsql/triggers/01_pr_log_dml_attempt.sql
3. plsql/triggers/02_fn_is_restricted_day.sql
4. plsql/triggers/03_trg_donation_compound.sql
5. plsql/triggers/04_trg_donor_rules.sql
6. plsql/triggers/05_trg_comm_org_rules.sql
7. plsql/triggers/06_trg_administrator_rules.sql
8. plsql/triggers/07_trg_food_category_rules.sql
9. plsql/triggers/08_trg_food_item_rules.sql
10. plsql/triggers/09_trg_food_request_rules.sql
11. plsql/triggers/10_trg_request_donation_rules.sql

Run 11_test_phase6_dml_rules.sql to test denied actions and weekend actions.

## How the rule works

- Monday to Friday: INSERT, UPDATE and DELETE are blocked.
- Saturday and Sunday: changes are allowed unless the date is listed in HOLIDAYS.
- HOLIDAYS stores public holiday dates in advance.
- The upcoming month means the next calendar month. The query in queries/12_upcoming_month_holidays.sql uses the first day of next month up to, but not including, the first day of the month after it.
- ADD_MONTHS handles month and year changes automatically.

## How auditing works

PR_LOG_DML_ATTEMPT uses an autonomous transaction. This is important because a denied DML statement is rolled back, but its DENIED audit row must remain saved.

A denied action is logged in the BEFORE trigger before the trigger raises an error. An allowed action is logged in the AFTER trigger after the DML statement completes.

DONATION uses one compound trigger. The other operational tables use simple statement-level triggers.

## Protected tables

DONOR, COMMUNITY_ORGANIZATION, ADMINISTRATOR, FOOD_CATEGORY, FOOD_ITEM, DONATION, FOOD_REQUEST and REQUEST_DONATION.

HOLIDAYS and AUDIT_LOG are not protected by the employee DML rule because the holiday list and audit process must be maintained separately.
