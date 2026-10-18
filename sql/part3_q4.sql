SELECT CustomerID,AccountNumber,Balance,
       ROW_NUMBER() OVER (PARTITION BY CustomerID
                          ORDER BY Balance DESC,AccountNumber) AS account_no
FROM Account ORDER BY CustomerID,account_no;
