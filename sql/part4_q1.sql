SELECT TransactionID,AccountNumber,Amount,
       ROUND(AVG(Amount) OVER (PARTITION BY AccountNumber
         ORDER BY TxnTimestamp,TransactionID
         ROWS BETWEEN 2 PRECEDING AND CURRENT ROW),2) AS moving_avg
FROM Transaction ORDER BY AccountNumber,TxnTimestamp,TransactionID;
