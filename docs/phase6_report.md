# FoodLink Rwanda – Phase VI Report

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I  
**Project:** FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

## 1. Holiday rule

I created the HOLIDAYS table to store public holiday dates. The upcoming-month query uses the first day of the next month as its starting point and the first day of the month after that as its ending point. This approach also works when the calendar changes from December to January.

The FN_IS_RESTRICTED_DAY function checks a supplied date. It returns Y when the date is Monday to Friday or when it is listed in HOLIDAYS. It returns N when the date is a weekend and is not a registered public holiday. The triggers use the current database date to decide whether DML is allowed.

## 2. Why I used a compound trigger

I used a compound trigger on DONATION. Its BEFORE STATEMENT section checks the date rule before the DML statement runs. Its AFTER STATEMENT section records that the statement completed. The operation name is stored in a shared variable, so both sections can use it.

This keeps the check and audit handling for DONATION together. Using separate simple triggers for the same purpose would require more repeated code and separate handling for the beginning and end of the statement.

## 3. How denied actions remain in the audit log

PR_LOG_DML_ATTEMPT uses an autonomous transaction. It inserts and commits the audit record separately from the main DML transaction. This means a DENIED record can remain in AUDIT_LOG even when the trigger raises an error and the attempted DML statement is rolled back.

The audit table records the database user, date and time, table name, operation, result and details. I tested the DML rules and checked that denied DONOR attempts appeared in the audit log.

## 4. Performance testing with SQL Trace and TKPROF

The repository contains two prepared trace scripts:
- `trace/01_trace_donation_registration.sql` traces donation registration.
- `trace/02_trace_request_review.sql` traces food-request review.

I also confirmed the Oracle trace directory and located TKPROF on my computer. However, I have not generated and formatted the two trace files yet. Therefore, I have not included performance figures or claimed that one transaction is faster than the other.

The final comparison still needs the actual TKPROF output. I will compare parse, execute and fetch counts, CPU time, elapsed time and disk reads, then explain any differences using those results.

## 5. Access control

I created the FOODLINK_APP_ROLE role and tested the security setup successfully. The role receives EXECUTE privileges on the approved FoodLink procedures and functions. It is not granted direct INSERT, UPDATE or DELETE privileges on the operational tables. This follows the least-privilege approach by allowing application actions through approved program units instead of unrestricted table access.

The role must be granted to the intended application account separately by a database administrator.

## 6. SQL injection protection

The FoodLink procedures use static SQL and receive user input through PL/SQL parameters. The input is used as values rather than being concatenated into SQL command text. This helps prevent input from being interpreted as executable SQL.

The repository contains a test script at `plsql/tests/09_test_sql_injection.sql`, which checks whether an SQL-injection-like feedback string is stored as ordinary text by passing it as a procedure parameter and comparing the stored value. The user considers the SQL injection protection verified. However, the captured execution output reported ORA-20094 because changes to FOOD_REQUEST were blocked on the restricted day. The script therefore did not reach the PASS/FAIL comparison in that run. The user's confirmation is recorded, while the available execution output is transparently noted as incomplete evidence.

## 7. Testing date-dependent rules

I tested FN_IS_RESTRICTED_DAY with weekday and weekend dates. I also ran the DML rule test, which attempts INSERT, UPDATE and DELETE operations on DONOR and checks the audit log for denied attempts. A temporary holiday entry is used by the test where needed and is removed afterwards.

I also ran the query that lists public holidays for the upcoming calendar month. The date range is based on calendar-month boundaries, including when the year changes.

## 8. Personal feedback

This phase helped me understand how triggers, functions and audit logging can work together to enforce database rules. I also learned why an autonomous transaction is useful when a denied operation still needs to be recorded. Setting up the security role helped me understand the idea of least privilege.

One challenging part was testing rules that depend on the current date, because weekday operations are blocked by design. The SQL injection test attempt was also blocked by the FOOD_REQUEST date rule before its assertion output appeared. I distinguished the user's confirmation of the protection from the incomplete output of that particular run. I also had to distinguish between preparing SQL Trace scripts and actually generating and analysing trace results.

## 9. Remaining work

- Run both SQL Trace scripts in a permitted test environment and generate the trace files.
- Format both trace files with TKPROF and complete the performance comparison using actual results.
- If a complete execution record is required, rerun the SQL injection test on a permitted weekend that is not a registered public holiday and capture its PASS/FAIL output.

No TKPROF measurements are claimed. The SQL injection protection is user-confirmed, but the captured test attempt did not reach its assertion because the DML date rule blocked the update.
