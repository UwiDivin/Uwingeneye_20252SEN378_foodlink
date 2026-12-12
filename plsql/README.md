# FoodLink Rwanda — Phase V: PL/SQL Development

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I  
**Project:** FoodLink Rwanda – Food Waste Reduction and Redistribution Management System

## 1. Scope

This phase implements the database logic required to manage food donations and community food requests. The implementation is limited to:

- Exactly **3 stored procedures**
- Exactly **3 stored functions**
- Exactly **3 analytical queries using window functions**
- **1 PL/SQL package**, including a private helper subprogram
- **1 explicit-cursor bulk-processing demonstration**
- Exception handling and transaction tests

All code uses the existing FoodLink tables. No new business tables or invented columns are required.

## 2. Stored procedures

| Procedure | Business problem solved | Why it belongs in the database |
|---|---|---|
| `PR_REGISTER_DONATION` | Registers a donor's food donation with its item, quantity, unit and expiry date. | It validates and inserts related data close to the tables, protecting the database from invalid donation records regardless of which application submits them. |
| `PR_REVIEW_REQUEST` | Allows an administrator to approve or reject a community food request and record feedback and the decision date. | Request status and decision fields must be updated consistently in one database operation. |
| `PR_ASSIGN_DONATION` | Links an existing donation to an approved food request in `REQUEST_DONATION`. | It checks the request and donation before creating the relationship, helping prevent invalid allocations. |

The procedures will demonstrate IN, OUT and IN OUT parameters. Procedures will not commit automatically; the caller controls COMMIT or ROLLBACK so multiple operations can be treated as one transaction.

## 3. Stored functions

| Function | Purpose | Business value |
|---|---|---|
| `FN_AVAILABLE_QUANTITY` | Returns the total quantity of active, available, non-expired donations for a food item. | Shows how much usable food is available. |
| `FN_REQUEST_TOTAL` | Returns the total quantity of donations linked to a request. | Helps an organization or administrator understand the quantity allocated to a request. |
| `FN_REQUEST_STATUS` | Returns the current status of a request using its request ID. | Allows request status to be checked consistently from SQL or PL/SQL. |

Functions will return values rather than change table data. Missing or invalid identifiers will be handled with clear, documented exceptions or safe results as appropriate.

## 4. Package

One package, `PKG_FOODLINK_UTILS`, will group shared validation logic used by the PL/SQL implementation. Its package body will contain at least one private helper subprogram that is not exposed in the package specification. The package will not introduce additional business procedures or functions beyond the three procedures and three functions listed above.

## 5. Explicit cursor and bulk processing

One explicit cursor will select eligible donation records for a batch operation. The demonstration will fetch rows with `BULK COLLECT` and apply the required batch DML with `FORALL` where appropriate. A PL/SQL record and collection will hold the fetched rows. The script will report the number of affected rows using an implicit cursor attribute such as `SQL%ROWCOUNT`.

The cursor will use the actual FoodLink table columns and a clearly stated business condition. It will not create extra stored procedures or functions.

## 6. Window-function analyses

Exactly three analytical queries will answer these business questions:

1. **Donation ranking:** Use `RANK()` to rank donations by quantity for each donor, helping identify the donor's largest contributions.
2. **Request timing:** Use `LAG()` to compare each community organization's request date with its previous request date, helping identify changes in request frequency.
3. **Running allocated quantity:** Use `SUM() OVER` to show the cumulative quantity allocated to each organization's requests over time. Quantities will first be aggregated per request to avoid double-counting when a request has multiple donation links.

Each query will include a short explanation of what its output tells the FoodLink team.

## 7. Data types, changing values and hardcoding

- Parameters and local variables will use table-column anchored types such as `DONATION.DONATION_ID%TYPE` and `FOOD_REQUEST.REQUEST_STATUS%TYPE` where suitable. Row variables may use `%ROWTYPE`.
- This reduces dependence on manually repeating column datatypes and sizes. If a referenced column changes, anchored declarations follow its datatype.
- IDs, quantities, statuses, feedback, dates and other changing business values will be passed as parameters or read from tables, not embedded as fixed sample values in the stored logic.
- Status values will be checked against the constraints already defined on the tables.

## 8. Exception handling

Each stored subprogram will handle expected errors and provide understandable messages. Relevant cases include:

- `NO_DATA_FOUND`: a requested donor, item, request or donation does not exist.
- `TOO_MANY_ROWS`: a lookup expected to return one row returns more than one.
- `DUP_VAL_ON_INDEX`: a duplicate primary or unique key is supplied.
- `INVALID_NUMBER` and `VALUE_ERROR`: invalid conversions or values.
- `ZERO_DIVIDE`: only if a calculation involves division.
- `OTHERS`: unexpected errors; the original error will be preserved or reported rather than silently ignored.

Oracle constraint errors, including foreign-key and check-constraint violations, will be caught where useful and translated into clear messages. Errors will not be hidden by returning a misleading success result.

## 9. Transaction control

The procedures will leave transaction control to the caller. Test scripts will demonstrate:

- A successful operation followed by COMMIT.
- A controlled operation followed by ROLLBACK.
- A SAVEPOINT followed by a partial rollback where appropriate.
- A failed operation, followed by a check that the affected data remains unchanged.

The tests will query the relevant tables before and after rollback to prove the result. A procedure will not commit work that the caller may need to roll back.

## 10. Testing and compilation

Testing will cover normal inputs, boundary or edge cases, and invalid inputs. Each test will state the expected result and compare it with the actual result. Tests will include valid donation registration, request approval/rejection, donation assignment, missing IDs, duplicate IDs, invalid quantities, and transaction rollback.

Compilation will be verified using Oracle's `USER_ERRORS` view and object status in `USER_OBJECTS`. The scripts will be run in the FoodLink PDB, and evidence screenshots will show the PDB name and successful results.

## 11. Naming conventions

- Procedures: `PR_` prefix, e.g. `PR_REGISTER_DONATION`.
- Functions: `FN_` prefix, e.g. `FN_REQUEST_TOTAL`.
- Package: `PKG_` prefix, e.g. `PKG_FOODLINK_UTILS`.
- Parameters: `P_` prefix; use `IN`, `OUT` or `IN OUT` explicitly.
- Local variables: `V_` prefix.
- Cursors: `C_` prefix.
- Exceptions: descriptive names, using user-defined exceptions where they improve clarity.

These conventions make each object's purpose and the role of its identifiers easier to recognize.

## 12. Planned file and execution order

1. `procedures/01_pr_register_donation.sql`
2. `procedures/02_pr_review_request.sql`
3. `procedures/03_pr_assign_donation.sql`
4. `functions/04_fn_available_quantity.sql`
5. `functions/05_fn_request_total.sql`
6. `functions/06_fn_request_status.sql`
7. `packages/07_pkg_foodlink_utils_spec.sql`
8. `packages/08_pkg_foodlink_utils_body.sql`
9. `procedures/09_bulk_donation_cursor.sql`
10. `analytics/10_donation_ranking.sql`
11. `analytics/11_request_timing_lag.sql`
12. `analytics/12_running_allocated_quantity.sql`
13. `tests/` — normal, edge, invalid-input and transaction tests, with expected and actual results.
14. `screenshots/` — evidence of compilation and test execution.

Every SQL script will begin with a comment header containing the student name, student ID, group and project title.
