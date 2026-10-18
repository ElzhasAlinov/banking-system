COPY (
SELECT a.AccountNumber, c.FirstName, c.LastName,
       b.BranchName, a.Balance, a.Currency
FROM Account a
JOIN Customer c ON c.CustomerID=a.CustomerID
JOIN Branch b ON b.BranchID=a.BranchID
WHERE a.Status='active' AND a.Currency IN ('KZT')
  AND a.Balance BETWEEN 100000 AND 3000000
  AND b.City LIKE 'A%'
ORDER BY a.Balance DESC, a.AccountNumber
) TO STDOUT
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
