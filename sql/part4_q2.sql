SELECT TransactionID,Amount,
       COUNT(*) OVER w AS nearby_count,
       SUM(Amount) OVER w AS nearby_total
FROM Transaction
WINDOW w AS (ORDER BY Amount
             RANGE BETWEEN 50000 PRECEDING AND 50000 FOLLOWING)
ORDER BY Amount,TransactionID;
