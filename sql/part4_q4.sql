SELECT TransactionID,AccountNumber,TxnTimestamp,
       LEAD(TxnTimestamp) OVER (PARTITION BY AccountNumber
           ORDER BY TxnTimestamp,TransactionID) AS next_time
FROM Transaction ORDER BY AccountNumber,TxnTimestamp,TransactionID;
