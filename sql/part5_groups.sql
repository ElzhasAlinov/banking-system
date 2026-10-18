CREATE ROLE teller_group NOLOGIN INHERIT;
CREATE ROLE loan_officer_group NOLOGIN NOINHERIT;
SELECT rolname,rolcanlogin,rolinherit,rolsuper,rolcreatedb,rolcreaterole
FROM pg_roles WHERE rolname IN ('teller_group','loan_officer_group')
ORDER BY rolname;
