# FoodLink Rwanda – Phase VI Report (Draft)

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I  
**Project:** FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

## 1. Holiday rule

The HOLIDAYS table stores public holidays in advance. The upcoming month is the next calendar month, starting with ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1) and ending before ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 2). This includes the correct month even when the year changes.

FN_IS_RESTRICTED_DAY checks the date being tested. It returns Y when the date is Monday to Friday or when the date exists in HOLIDAYS. It returns N for a weekend that is not a public holiday. The trigger uses today's date, while the separate query lists the upcoming month's holidays.

## 2. Why a compound trigger is used

The DONATION table uses a compound trigger. It shares the operation name between the BEFORE STATEMENT and AFTER STATEMENT sections. It checks the rule before the statement runs and records a successful attempt after the statement completes.

Using only separate simple triggers would require repeated code and separate handling for the start and end of the statement. That makes it easier for the audit logic to become inconsistent.

## 3. Auditing denied actions

PR_LOG_DML_ATTEMPT uses PRAGMA AUTONOMOUS_TRANSACTION. It inserts and commits the audit record independently from the main transaction. Therefore, when a trigger blocks an action and Oracle rolls back that DML statement, the DENIED audit record remains saved.

The audit log stores the database user, timestamp, table, operation, result and details.

## 4. Performance: SQL Trace and TKPROF

Two transactions are traced: donation registration and food-request review. The trace files must be formatted with TKPROF and compared using parse, execute and fetch counts, CPU time, elapsed time and disk reads.

**Results to complete after running TKPROF:**
- Donation registration: [add parse, execute, fetch and timing values].
- Request review: [add parse, execute, fetch and timing values].
- Comparison and possible improvements: [complete from the actual TKPROF output].

## 5. Access control

FOODLINK_APP_ROLE follows least privilege. It receives EXECUTE permission on the approved FoodLink procedures and functions. The role is not given direct INSERT, UPDATE or DELETE privileges on operational tables. The role must be granted to the intended application account by the database administrator.

## 6. SQL injection

The existing FoodLink procedures use static SQL and PL/SQL parameters. User input is passed as values rather than joined into SQL command text. The SQL injection test passes a string such as x' OR '1'='1 -- as feedback and checks that it is stored as ordinary text. It does not become executable SQL.

## 7. Testing date-dependent rules

The function can be tested with both weekday and weekend dates using the date parameter. The trigger test temporarily adds today's date to HOLIDAYS, attempts INSERT, UPDATE and DELETE, and checks that each attempt is denied and logged. It then removes the temporary holiday. On a non-holiday weekend, the test also checks that an INSERT and DELETE are allowed and logged.

## 8. Feedback

[Complete this section after running the tests. Explain what worked well, what was difficult, and what you would improve with more time.]

## Evidence to add

- Screenshot of the FoodLink PDB name and successful table creation.
- Screenshot of function and trigger compilation.
- Screenshot of denied INSERT, UPDATE and DELETE attempts.
- Screenshot showing DENIED rows in AUDIT_LOG.
- Screenshot showing an allowed weekend operation.
- Screenshot of the SQL injection test.
- Both TKPROF output files and a screenshot of the comparison.
- Screenshot showing that a user without required privileges is blocked.
