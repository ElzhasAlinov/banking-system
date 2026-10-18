SELECT AccountNumber,BranchID,Currency,Balance,
       SUM(Balance) OVER (PARTITION BY BranchID,Currency) AS branch_total
FROM Account ORDER BY BranchID,AccountNumber;
