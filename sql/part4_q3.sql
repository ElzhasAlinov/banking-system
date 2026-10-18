SELECT PaymentID,LoanID,PaymentDate,
       LAG(PaymentDate) OVER w AS previous_date,
       PaymentDate-LAG(PaymentDate) OVER w AS days_since_previous
FROM LoanPayment
WINDOW w AS (PARTITION BY LoanID ORDER BY PaymentDate,PaymentID)
ORDER BY LoanID,PaymentDate,PaymentID;
