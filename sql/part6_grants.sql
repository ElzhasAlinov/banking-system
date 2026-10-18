REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT CONNECT ON DATABASE bank_project TO teller_group,loan_officer_group;
GRANT USAGE ON SCHEMA public TO teller_group,loan_officer_group;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO teller_group,loan_officer_group;
GRANT INSERT,UPDATE ON Customer,Account,Card,Transaction TO teller_group;
GRANT INSERT,UPDATE ON Loan,CustomerLoan,LoanPayment TO loan_officer_group;
SELECT grantee,table_name,string_agg(privilege_type,', ' ORDER BY privilege_type)
 AS privileges
FROM information_schema.role_table_grants
WHERE grantee IN ('teller_group','loan_officer_group')
GROUP BY grantee,table_name ORDER BY grantee,table_name;
