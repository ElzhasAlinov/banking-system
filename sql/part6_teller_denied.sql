SET ROLE teller_group;
SELECT LoanID,Amount FROM Loan ORDER BY LoanID LIMIT 1;
UPDATE Loan SET Amount=Amount+1 WHERE LoanID=1;
RESET ROLE;
