-- Run once on the source, then on the copy and the restored database.
SELECT current_database() AS database_name;
SELECT table_name FROM information_schema.tables
WHERE table_schema = 'public' AND table_type = 'BASE TABLE' ORDER BY table_name;
SELECT accounttypeid, typename, interestrate, minbalance FROM accounttype ORDER BY accounttypeid;
SELECT count(*) AS account_types FROM accounttype;
