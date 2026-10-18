SET SESSION AUTHORIZATION officer_alinov;
SET ROLE loan_officer_group;
SELECT session_user,current_user;
BEGIN;
SELECT LoanID,Amount FROM Loan ORDER BY LoanID LIMIT 1;
UPDATE Loan SET Amount=Amount+1 WHERE LoanID=1 RETURNING LoanID,Amount;
INSERT INTO LoanPayment (PaymentID,LoanID,PaymentDate,PrincipalPart,InterestPart,Status)
VALUES (99,1,DATE '2025-04-01',1000,100,'paid');
ROLLBACK;
RESET ROLE;
RESET SESSION AUTHORIZATION;
