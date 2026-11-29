
-- Example 1: Transaction Type classified by amount

SELECT
    transaction_id, fund_id, transaction_type, amount,

    CASE
        WHEN amount < 5000 THEN 'Small Transaction'
        WHEN amount BETWEEN 5000 AND 15000 THEN 'Medium Transaction'
        WHEN amount > 15000 THEN 'Large Transaction'
        ELSE 'Unknown'
    END AS transaction_category

FROM transactions;



--  Example 2: Transaction Type 

SELECT
    transaction_id, fund_id, transaction_type, amount,

    CASE
        WHEN transaction_type ='BUY' THEN 'Purchase'
        WHEN transaction_type ='SELL' THEN 'Redemption'
        ELSE 'Other'
    END AS Transaction_category

FROM transactions;

-- Example 3: Categorizing Transactions by Type and Amount 

SELECT
    transaction_id, fund_id, transaction_type, amount,

    CASE
        WHEN transaction_type ='BUY' AND amount >10000 THEN 'Large Purchase'
        WHEN transaction_type ='SELL' AND amount>10000 THEN 'Large Redemption'
        ELSE 'Regular transaction'
    END AS Transaction_category

FROM transactions;

-- Example 4: Transaction Classification Using BETWEEN

SELECT
    transaction_id, fund_id, transaction_type, amount,

    CASE
		WHEN amount < 1000 THEN 'Very Small Transaction'
        WHEN  amount between 1000 and 6500 THEN 'Small transaction'
        WHEN amount between 6501 and 13000 THEN 'Medium transaction'
        ELSE  'Large transaction'
	END AS Transaction_category

FROM transactions;



