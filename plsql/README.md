# FoodLink Rwanda – Phase V: PL/SQL Development

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I  
**Project:** FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

## 1. What I will do

In this phase, I will use PL/SQL to handle some of the main activities in FoodLink Rwanda.

I will create:
- 3 stored procedures
- 3 stored functions
- 1 package with a private helper subprogram
- 1 explicit cursor that uses bulk processing
- 3 queries using window functions
- Tests for errors and transactions

I will use the tables that are already in my FoodLink database.

## 2. Stored procedures

| Procedure | What it will do | Why I will use PL/SQL |
|---|---|---|
| `PR_REGISTER_DONATION` | Add a food donation from a donor, including the food item, quantity, unit and expiry date. | It will check the information before saving the donation. |
| `PR_REVIEW_REQUEST` | Allow an administrator to approve or reject a food request and add feedback. | It will update the request details in one place. |
| `PR_ASSIGN_DONATION` | Connect an available donation to an approved food request. | It will check the request and donation before linking them. |

I will use IN, OUT and IN OUT parameters in the procedures. I will let the person running the procedure decide when to COMMIT or ROLLBACK.

## 3. Stored functions

| Function | What it will return | Why it is useful |
|---|---|---|
| `FN_AVAILABLE_QUANTITY` | The total quantity of available, active and not-expired donations for a food item. | It shows how much food is available. |
| `FN_REQUEST_TOTAL` | The total quantity of donations linked to a request. | It shows how much food has been assigned to that request. |
| `FN_REQUEST_STATUS` | The current status of a food request. | It makes it easy to check whether a request is pending, approved or rejected. |

The functions will return information. They will not change the data in the tables.

## 4. Package

I will create one package called `PKG_FOODLINK_UTILS`. It will keep shared helper code in one place. The package body will also have a private helper subprogram, which means it can be used inside the package but not called directly from outside.

## 5. Explicit cursor and bulk processing

I will use one explicit cursor to get a group of donation records. I will use `BULK COLLECT` to fetch the records together and `FORALL` to process them in a batch where suitable.

I will also use a PL/SQL record and collection to hold the records. I will show how many rows were affected using an implicit cursor attribute such as `SQL%ROWCOUNT`.

## 6. Window-function queries

I will write exactly three queries:

1. **Donation ranking:** Use `RANK()` to rank donations by quantity for each donor. This will show each donor's larger donations.
2. **Request dates:** Use `LAG()` to compare an organization's request date with its previous request date. This will help show how often the organization makes requests.
3. **Running total:** Use `SUM() OVER` to show the running total of food quantities assigned to an organization's requests over time. I will first calculate the total for each request to avoid counting the same request more than once.

I will explain what each query shows and how it can help FoodLink.

## 7. Data types and values

I will use `%TYPE` when declaring variables that use the same datatype as a table column. For example, `DONATION.DONATION_ID%TYPE`. I can also use `%ROWTYPE` when I need to store a full row.

This will help keep my code correct if a column's datatype or size changes. I will pass changing values, such as IDs, quantities and dates, as parameters instead of fixing them inside the code.

## 8. Handling errors

I will handle errors and show messages that are easy to understand. Some errors I may need to handle are:

- `NO_DATA_FOUND`: the record does not exist.
- `DUP_VAL_ON_INDEX`: an ID or other unique value already exists.
- `VALUE_ERROR` or `INVALID_NUMBER`: a value is not in the expected format.
- `OTHERS`: any other error that was not handled separately.

I will also handle database constraint errors where needed. I will not hide errors or show a success message when an operation has failed.

## 9. Transactions

I will test COMMIT, ROLLBACK and SAVEPOINT.

I will first check the data, run an operation, and then check the data again after COMMIT or ROLLBACK. This will help me prove that a rollback returns the data to its previous state.

The procedures will not COMMIT by themselves. This gives the person running them control over the transaction.

## 10. Testing and compilation

I will test:
- Correct information.
- Missing or invalid IDs.
- Duplicate IDs.
- Invalid quantities.
- Approving and rejecting requests.
- Assigning donations.
- COMMIT and ROLLBACK.

For each test, I will write what I expect to happen and check it against the actual result.

I will also check that my PL/SQL objects compile without errors using Oracle's `USER_ERRORS` and `USER_OBJECTS` views. I will take screenshots showing the FoodLink PDB and the results.

## 11. Naming rules

I will use simple and clear names:
- Procedures start with `PR_`.
- Functions start with `FN_`.
- Packages start with `PKG_`.
- Parameters start with `P_`.
- Local variables start with `V_`.
- Cursors start with `C_`.

This will make it easier to understand what each name is used for.

## 12. File order

I will create and run the files in this order:

1. `procedures/01_pr_register_donation.sql`
2. `procedures/02_pr_review_request.sql`
3. `procedures/03_pr_assign_donation.sql`
4. `functions/01_fn_available_quantity.sql`
5. `functions/02_fn_request_total.sql`
6. `functions/03_fn_request_status.sql`
7. `packages/07_pkg_foodlink_utils_spec.sql`
8. `packages/08_pkg_foodlink_utils_body.sql`
9. `procedures/09_bulk_donation_cursor.sql`
10. `analytics/10_donation_ranking.sql`
11. `analytics/11_request_timing_lag.sql`
12. `analytics/12_running_allocated_quantity.sql`
13. `tests/` – test scripts, transaction checks and compilation checks.
14. `screenshots/` – screenshots showing successful creation or execution.

Every SQL script will have a comment at the top with my name, student ID, group and project title.
