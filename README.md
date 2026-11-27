# Oracle SQL Performance Tuning | Transaction Report

This Oracle 19c demo compares execution plans for an account-level monthly report before and after adding a composite index. It generates 100,000 synthetic transactions.

## Run in Oracle SQL Developer

1. Connect to a practice schema with permission and quota to create tables and indexes.
2. Open and run setup.sql with F5 (Run Script).
3. Open and run tuning_demo.sql with F5. Run the scripts once in a fresh practice schema.

Both report queries should return 8 transactions totaling 811.28. This expected output was checked from the data-generation formula. The scripts and plans still need to be run on Oracle.

## Compare the plans

The baseline is expected to scan the transaction table. With the index on (account_id, txn_date), Oracle can use the account equality and the date range as access predicates. The amount is stored in the table, so the plan may also show table access by rowid. Oracle chooses the access path based on its cost estimates.

Compare the operation and predicate sections of the two plans. The date range uses an inclusive March 1 and exclusive April 1 boundary, which also works for dates with a time component. EXPLAIN PLAN shows estimates. Record actual logical reads using DBMS_XPLAN.DISPLAY_CURSOR with runtime statistics if you want to quantify the change.

## LinkedIn project description

Oracle SQL Performance Tuning | Transaction Report

Personal Oracle 19c demo using 100,000 synthetic transactions. It includes reproducible scripts for comparing a monthly report's execution plans before and after adding a composite index.
