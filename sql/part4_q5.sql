SELECT PaymentID,LoanID,PrincipalPart,
       FIRST_VALUE(PrincipalPart) OVER w AS first_principal
FROM LoanPayment
WINDOW w AS (PARTITION BY LoanID ORDER BY PaymentDate,PaymentID
 ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
ORDER BY LoanID,PaymentDate,PaymentID;
