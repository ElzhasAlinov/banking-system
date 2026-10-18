SELECT t.TransactionID,t.AccountNumber,t.Amount,
       SUM(CASE WHEN tt.Direction='credit' THEN t.Amount ELSE -t.Amount END)
       OVER (PARTITION BY t.AccountNumber ORDER BY t.TxnTimestamp,t.TransactionID
             ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS net_movement
FROM Transaction t JOIN TransactionType tt
ON tt.TransactionTypeID=t.TransactionTypeID
ORDER BY t.AccountNumber,t.TxnTimestamp,t.TransactionID;
