-- Keep synthetic benchmark data separate from bank records.
CREATE TEMP TABLE transaction_benchmark AS
SELECT i AS transaction_id, a.accountnumber,
       timestamp '2025-01-01 00:00' + i * interval '1 minute' AS txn_timestamp,
       (1000 + (i % 7000))::numeric(14,2) AS amount
FROM generate_series(1, 60000) AS sample(i)
JOIN (SELECT accountnumber, row_number() OVER (ORDER BY accountnumber) AS n
      FROM account) AS a ON a.n = 1 + i % 8;

ANALYZE transaction_benchmark;
EXPLAIN (ANALYZE, BUFFERS)
SELECT transaction_id, txn_timestamp, amount
FROM transaction_benchmark
WHERE accountnumber = 'KZ11BANK0000000001'
  AND txn_timestamp >= timestamp '2025-01-23 00:00'
  AND txn_timestamp <  timestamp '2025-01-24 00:00'
ORDER BY txn_timestamp DESC;

CREATE INDEX transaction_benchmark_account_time_idx
    ON transaction_benchmark (accountnumber, txn_timestamp DESC);
ANALYZE transaction_benchmark;
EXPLAIN (ANALYZE, BUFFERS)
SELECT transaction_id, txn_timestamp, amount
FROM transaction_benchmark
WHERE accountnumber = 'KZ11BANK0000000001'
  AND txn_timestamp >= timestamp '2025-01-23 00:00'
  AND txn_timestamp <  timestamp '2025-01-24 00:00'
ORDER BY txn_timestamp DESC;

SELECT count(*) AS matching_rows FROM transaction_benchmark
WHERE accountnumber = 'KZ11BANK0000000001'
  AND txn_timestamp >= timestamp '2025-01-23 00:00'
  AND txn_timestamp <  timestamp '2025-01-24 00:00';

CREATE INDEX IF NOT EXISTS transaction_account_time_idx
    ON public.transaction (accountnumber, txntimestamp DESC);
SELECT indexname, indexdef FROM pg_indexes
WHERE schemaname = 'public' AND tablename = 'transaction'
ORDER BY indexname;
