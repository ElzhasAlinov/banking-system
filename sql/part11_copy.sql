-- Run from the maintenance database postgres after closing bank_project sessions.
-- The target must be a new database.
SELECT datname FROM pg_database WHERE datname IN ('bank_project', 'bank_project_copy')
ORDER BY datname;
SELECT pid, usename, application_name, state
FROM pg_stat_activity WHERE datname = 'bank_project' ORDER BY pid;
CREATE DATABASE bank_project_copy WITH TEMPLATE bank_project;
SELECT datname FROM pg_database WHERE datname IN ('bank_project', 'bank_project_copy')
ORDER BY datname;
