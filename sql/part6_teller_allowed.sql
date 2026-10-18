BEGIN;
SET LOCAL ROLE teller_group;
SELECT session_user,current_user;
SELECT AccountNumber,Balance FROM Account ORDER BY AccountNumber LIMIT 2;
INSERT INTO Customer (CustomerID,FirstName,LastName,IIN,DateOfBirth,City,Address,Phone)
VALUES (99,'Test','Customer','990101999999',DATE '1999-01-01','Almaty','Test','000');
UPDATE Account SET Balance=Balance+1
WHERE AccountNumber='KZ11BANK0000000001' RETURNING AccountNumber,Balance;
ROLLBACK;
