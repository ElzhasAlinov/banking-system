COPY (
SELECT COALESCE(jsonb_agg(to_jsonb(q)), '[]'::jsonb)::text
FROM (
SELECT c.CustomerID, c.FirstName, c.LastName,
       (SELECT jsonb_agg(jsonb_build_object(
           'account',a.AccountNumber,'balance',a.Balance,'currency',a.Currency)
           ORDER BY a.AccountNumber)
        FROM Account a WHERE a.CustomerID=c.CustomerID) AS accounts
FROM Customer c ORDER BY c.CustomerID
) q
) TO STDOUT
WITH (FORMAT csv, DELIMITER E'\x02', QUOTE E'\x01',
      ESCAPE E'\x01', ENCODING 'UTF8');
