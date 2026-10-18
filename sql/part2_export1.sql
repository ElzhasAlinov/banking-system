COPY (
SELECT COALESCE(jsonb_agg(to_jsonb(q)), '[]'::jsonb)::text
FROM (
SELECT l.LoanID, lt.TypeName AS loan_type,
       b.BranchName, l.Amount, l.Status
FROM Loan l JOIN LoanType lt ON lt.LoanTypeID=l.LoanTypeID
JOIN Branch b ON b.BranchID=l.BranchID
ORDER BY l.LoanID
) q
) TO STDOUT
WITH (FORMAT csv, DELIMITER E'\x02', QUOTE E'\x01',
      ESCAPE E'\x01', ENCODING 'UTF8');
