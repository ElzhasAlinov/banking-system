SELECT TransactionID,AccountNumber,Amount,
       NTH_VALUE(Amount,2) OVER w AS second_amount
FROM Transaction
WINDOW w AS (PARTITION BY AccountNumber ORDER BY TxnTimestamp,TransactionID
 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
ORDER BY AccountNumber,TxnTimestamp,TransactionID;
