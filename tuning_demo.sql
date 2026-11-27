WHENEVER SQLERROR EXIT SQL.SQLCODE
SET LINESIZE 180
SET PAGESIZE 100

PROMPT Baseline report
SELECT COUNT(*) AS txn_count, SUM(amount) AS total_amount
FROM demo_transactions
WHERE account_id = 42
  AND txn_date >= DATE '2026-03-01'
  AND txn_date <  DATE '2026-04-01';

EXPLAIN PLAN SET STATEMENT_ID = 'DEMO_BEFORE' FOR
SELECT COUNT(*) AS txn_count, SUM(amount) AS total_amount
FROM demo_transactions
WHERE account_id = 42
  AND txn_date >= DATE '2026-03-01'
  AND txn_date <  DATE '2026-04-01';

SELECT plan_table_output
FROM TABLE(DBMS_XPLAN.DISPLAY('PLAN_TABLE', 'DEMO_BEFORE', 'TYPICAL'));

CREATE INDEX demo_txn_acct_date_ix
ON demo_transactions (account_id, txn_date);

EXEC DBMS_STATS.GATHER_TABLE_STATS(USER, 'DEMO_TRANSACTIONS', cascade => TRUE);

PROMPT Report after adding the index
SELECT COUNT(*) AS txn_count, SUM(amount) AS total_amount
FROM demo_transactions
WHERE account_id = 42
  AND txn_date >= DATE '2026-03-01'
  AND txn_date <  DATE '2026-04-01';

EXPLAIN PLAN SET STATEMENT_ID = 'DEMO_AFTER' FOR
SELECT COUNT(*) AS txn_count, SUM(amount) AS total_amount
FROM demo_transactions
WHERE account_id = 42
  AND txn_date >= DATE '2026-03-01'
  AND txn_date <  DATE '2026-04-01';

SELECT plan_table_output
FROM TABLE(DBMS_XPLAN.DISPLAY('PLAN_TABLE', 'DEMO_AFTER', 'TYPICAL'));
