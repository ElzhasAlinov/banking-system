SELECT PaymentID,LoanID,PrincipalPart,
       LAST_VALUE(PrincipalPart) OVER w AS last_principal
FROM LoanPayment
WINDOW w AS (PARTITION BY LoanID ORDER BY PaymentDate,PaymentID
 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
ORDER BY LoanID,PaymentDate,PaymentID;
