SELECT rolname, rolcanlogin, rolinherit, rolsuper, rolcreatedb, rolcreaterole
FROM pg_roles WHERE rolname = 'teller_group';

SELECT g.rolname AS group_role, m.rolname AS member, granter.rolname AS granted_by,
       a.inherit_option, a.set_option
FROM pg_auth_members a
JOIN pg_roles g ON g.oid = a.roleid
JOIN pg_roles m ON m.oid = a.member
JOIN pg_roles granter ON granter.oid = a.grantor
WHERE g.rolname = 'teller_group' ORDER BY m.rolname;

SELECT table_name, grantor, string_agg(privilege_type, ', ' ORDER BY privilege_type) AS privileges
FROM information_schema.role_table_grants
WHERE table_schema = 'public' AND grantee = 'teller_group'
GROUP BY table_name, grantor ORDER BY table_name;

SELECT oid, relname, relkind, relpersistence, relhasindex, pg_get_userbyid(relowner) AS owner
FROM pg_class WHERE oid = 'public.transaction'::regclass;

SELECT attnum, attname, format_type(atttypid, atttypmod) AS data_type, attnotnull
FROM pg_attribute
WHERE attrelid = 'public.transaction'::regclass AND attnum > 0 AND NOT attisdropped
ORDER BY attnum;

SELECT conname, contype, pg_get_constraintdef(oid) AS definition
FROM pg_constraint WHERE conrelid = 'public.transaction'::regclass ORDER BY conname;

SELECT p.indexname, c.oid AS index_oid, p.indexdef
FROM pg_indexes p JOIN pg_class c ON c.oid = to_regclass(format('%I.%I', p.schemaname, p.indexname))
WHERE p.schemaname = 'public' AND p.tablename = 'transaction' ORDER BY p.indexname;

SELECT has_table_privilege('teller_group', 'public.transaction', 'SELECT') AS can_select,
       has_table_privilege('teller_group', 'public.transaction', 'INSERT') AS can_insert,
       has_table_privilege('teller_group', 'public.transaction', 'UPDATE') AS can_update,
       has_table_privilege('teller_group', 'public.transaction', 'DELETE') AS can_delete;
