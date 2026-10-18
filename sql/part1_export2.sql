COPY (
SELECT b.BranchName, a.Currency, COUNT(*) AS active_accounts,
       SUM(a.Balance) AS total_balance
FROM Branch b JOIN Account a ON a.BranchID=b.BranchID
WHERE a.Status='active'
GROUP BY b.BranchID,b.BranchName,a.Currency
HAVING SUM(a.Balance)>0
ORDER BY total_balance DESC,b.BranchName
) TO STDOUT
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
