SELECT LoanID,BranchID,Amount,
       COUNT(*) OVER (PARTITION BY BranchID) AS branch_loans,
       SUM(Amount) OVER (PARTITION BY BranchID) AS branch_amount
FROM Loan ORDER BY BranchID,LoanID;
