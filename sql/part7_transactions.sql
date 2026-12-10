-- Execute once on the supplied seed or on a fresh disposable database.
SELECT 'initial' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;

BEGIN;
UPDATE account SET balance = balance - 30000 WHERE accountnumber = 'KZ11BANK0000000001';
UPDATE account SET balance = balance + 10000 WHERE accountnumber = 'KZ11BANK0000000002';
UPDATE account SET balance = balance + 20000 WHERE accountnumber = 'KZ11BANK0000000003';
SELECT 'before rollback' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;
ROLLBACK;
SELECT 'after rollback' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;

BEGIN;
UPDATE account SET balance = balance - 10000 WHERE accountnumber = 'KZ11BANK0000000001';
UPDATE account SET balance = balance + 10000 WHERE accountnumber = 'KZ11BANK0000000002';
SAVEPOINT before_second_transfer;
UPDATE account SET balance = balance - 20000 WHERE accountnumber = 'KZ11BANK0000000001';
UPDATE account SET balance = balance + 20000 WHERE accountnumber = 'KZ11BANK0000000003';
SELECT 'before rollback to savepoint' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;
ROLLBACK TO SAVEPOINT before_second_transfer;
SELECT 'after rollback to savepoint' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;
COMMIT;

SELECT 'after commit' AS step, accountnumber, balance FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003')
ORDER BY accountnumber;
SELECT sum(balance) AS selected_accounts_total FROM account
WHERE accountnumber IN ('KZ11BANK0000000001', 'KZ11BANK0000000002', 'KZ11BANK0000000003');
