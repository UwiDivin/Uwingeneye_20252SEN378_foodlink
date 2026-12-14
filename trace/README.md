# FoodLink Rwanda – SQL Trace and TKPROF (Phase VI)

**Student:** Uwingeneye Divin  
**Student ID:** 20252SEN378  
**Group:** I

## What I am doing here

In this part of Phase VI, I use SQL Trace to examine two transactions in my FoodLink database. I want to see how Oracle processes each transaction and compare the resources they use.

The two transactions I am tracing are:

1. `01_trace_donation_registration.sql` – registers a food donation.
2. `02_trace_request_review.sql` – reviews a food request.

I run each script separately while connected to my FoodLink PDB. The scripts roll back their test changes after running. I must run them on a weekend that is not registered as a public holiday, because my Phase VI triggers block these DML operations on weekdays and public holidays.

## Finding the trace files

After running a trace script, I use this query to find the database trace directory:

```sql
SELECT VALUE
FROM V$DIAG_INFO
WHERE NAME = 'Diag Trace';
```

I may need help from the database administrator if my account does not have permission to view this information or access the trace files.

## Formatting the trace files with TKPROF

Once I have located the two trace files, I use TKPROF to format them so I can read and compare the results:

```bash
tkprof transaction_a.trc transaction_a.txt SORT=EXECPU,FCHCPU
tkprof transaction_b.trc transaction_b.txt SORT=EXECPU,FCHCPU
```

I save the formatted output files in this folder. I then compare the parse, execute and fetch counts, CPU time, elapsed time and disk reads for both transactions. From the results, I explain which transaction used more resources and whether anything could be improved.

## Current status

The two SQL scripts are prepared, but the trace files and TKPROF reports are not here yet. I still need to run the scripts in Oracle, locate the generated trace files and format them with TKPROF. I will use the actual results from my database for the comparison rather than making up figures.
