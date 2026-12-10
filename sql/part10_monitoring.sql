SELECT pid, usename, application_name, state, wait_event_type
FROM pg_stat_activity WHERE datname = current_database() ORDER BY application_name, pid;

SELECT pid, usename, application_name, wait_event
FROM pg_stat_activity WHERE datname = current_database() AND state = 'active' ORDER BY pid;

SELECT datname, numbackends, tup_returned, tup_fetched
FROM pg_stat_database WHERE datname = current_database();

SELECT xact_commit, xact_rollback FROM pg_stat_database WHERE datname = current_database();

SELECT relname, seq_scan, idx_scan, n_live_tup, n_tup_upd
FROM pg_stat_all_tables WHERE schemaname = 'public' AND relname = 'account';

SELECT relname, n_tup_upd FROM pg_stat_all_tables
WHERE schemaname = 'public' ORDER BY n_tup_upd DESC, relname;

SELECT relname, indexrelname, idx_scan, idx_tup_read, idx_tup_fetch
FROM pg_stat_all_indexes WHERE schemaname = 'public' AND relname = 'account'
ORDER BY indexrelname;

SELECT relname, indexrelname, idx_scan FROM pg_stat_all_indexes
WHERE schemaname = 'public' ORDER BY idx_scan DESC, indexrelname LIMIT 10;
