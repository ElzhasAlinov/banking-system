CREATE ROLE teller_alinov LOGIN INHERIT
 VALID UNTIL '2027-12-31 23:59:59+05' CONNECTION LIMIT 2;
CREATE ROLE teller_toleu LOGIN INHERIT
 VALID UNTIL '2027-06-30 23:59:59+05' CONNECTION LIMIT 3;
CREATE ROLE officer_alinov LOGIN NOINHERIT
 VALID UNTIL '2027-12-31 23:59:59+05' CONNECTION LIMIT 2;
CREATE ROLE officer_toleu LOGIN NOINHERIT
 VALID UNTIL '2027-06-30 23:59:59+05' CONNECTION LIMIT 3;
GRANT teller_group TO teller_alinov,teller_toleu;
GRANT loan_officer_group TO officer_alinov,officer_toleu;
SELECT g.rolname AS group_role,u.rolname AS member,m.inherit_option,m.set_option
FROM pg_auth_members m JOIN pg_roles g ON g.oid=m.roleid
JOIN pg_roles u ON u.oid=m.member
WHERE g.rolname IN ('teller_group','loan_officer_group')
ORDER BY g.rolname,u.rolname;
