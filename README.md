# Banking System

Advanced Database Theory, Parts 0–11. Elzhas Alinov and Yelaman Toleu, IT3-2301.

The package contains the SQL, entity-relationship diagram, CSV and JSON exports, execution transcripts and a custom-format PostgreSQL backup. The project was run on PostgreSQL 17.6.

## Reproduce the work

Use a disposable PostgreSQL instance and an administrator role. These examples assume the connection host, port and user are already set through `PGHOST`, `PGPORT` and `PGUSER`. Start in the package directory.

```text
psql -X -v ON_ERROR_STOP=1 -d postgres -f sql/00_create_database.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part0_schema.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part5_groups.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part5_users.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part6_grants.sql
```

Run the Part 1 and Part 2 scripts with `psql -X -q -v ON_ERROR_STOP=1 -d bank_project -f <script> -o <output>` to write the exports. The first JSON export is the loan portfolio. The second is the customer account list. Parts 3 and 4 each contain seven read-only queries.

Part 6 has two allowed and two denied tests. Denied tests should produce a permission error. The role scripts omit passwords, and the packaged checks switch roles from an administrator session.

```text
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part7_transactions.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part8_indexes.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part9_catalogs.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part10_monitoring.sql
```

Run Part 7 only once per clean seed. The first transfer commits at the end. The temporary benchmark in Part 8 is dropped when that psql session closes. To reproduce the active-worker example in Part 10, start `SELECT pg_sleep(10)` in another session, then run the monitoring SQL while it is active. Monitoring counters and timings vary.

## Copy and restore

Close connections to bank_project before cloning it. Run the copy from the maintenance database. The copy and restore target names must be unused.

```text
psql -X -v ON_ERROR_STOP=1 -d postgres -f sql/part11_copy.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project -f sql/part11_verify.sql
psql -X -v ON_ERROR_STOP=1 -d bank_project_copy -f sql/part11_verify.sql
pg_dump -Fc -d bank_project -f bank_project.dump
psql -X -v ON_ERROR_STOP=1 -d postgres -c "CREATE DATABASE bank_project_restore"
pg_restore --exit-on-error -d bank_project_restore bank_project.dump
psql -X -v ON_ERROR_STOP=1 -d bank_project_restore -f sql/part11_verify.sql
```

Use the included archive for a restore-only demonstration. Create the roles before restoring so PostgreSQL can restore their grants. The database archive does not contain cluster-wide role definitions. The original run compared all 15 public tables, 82 rows, 25 index definitions and 63 constraints between the source, the template copy and the dump restore. See `evidence/part11_comparison.txt`.
