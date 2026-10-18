SELECT AccountNumber,Balance,
       NTILE(3) OVER (ORDER BY Balance DESC,AccountNumber) AS balance_group
FROM Account WHERE Status='active' AND Currency='KZT'
ORDER BY Balance DESC,AccountNumber;
