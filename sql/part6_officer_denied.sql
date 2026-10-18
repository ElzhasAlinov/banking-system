SET ROLE loan_officer_group;
SELECT AccountNumber,Balance FROM Account ORDER BY AccountNumber LIMIT 1;
UPDATE Account SET Balance=Balance+1 WHERE AccountNumber='KZ11BANK0000000001';
RESET ROLE;
