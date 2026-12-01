
SELECT *
FROM transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM transactions );


SELECT *
FROM transactions
WHERE fund_id IN (
    SELECT fund_id FROM transactions
    WHERE amount> 10000
);
