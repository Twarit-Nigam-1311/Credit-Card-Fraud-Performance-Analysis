CREATE TABLE transactions (
    transaction_time FLOAT, -- Seconds elapsed between this and the first transaction
    V1 FLOAT, V2 FLOAT, V3 FLOAT, V4 FLOAT, V5 FLOAT, 
    V6 FLOAT, V7 FLOAT, V8 FLOAT, V9 FLOAT, V10 FLOAT, 
    V11 FLOAT, V12 FLOAT, V13 FLOAT, V14 FLOAT, V15 FLOAT, 
    V16 FLOAT, V17 FLOAT, V18 FLOAT, V19 FLOAT, V20 FLOAT, 
    V21 FLOAT, V22 FLOAT, V23 FLOAT, V24 FLOAT, V25 FLOAT, 
    V26 FLOAT, V27 FLOAT, V28 FLOAT,
    amount DECIMAL(10, 2),
    class INT -- 0 for legitimate, 1 for fraud
);

SELECT * FROM transactions

SELECT 
    COUNT(*) AS total_transactions,
    SUM(class) AS total_fraud_transactions,
    ROUND(AVG(class) * 100, 4) AS fraud_percentage
FROM transactions;

SELECT *
FROM transactions
WHERE amount > (
    SELECT PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY amount) 
    FROM transactions
)
ORDER BY amount DESC;

SELECT 
    CASE 
        WHEN amount <= 10 THEN '0-10'
        WHEN amount <= 100 THEN '11-100'
        WHEN amount <= 1000 THEN '101-1000'
        ELSE '1000+' 
    END AS amount_bucket,
    COUNT(*) AS total_count,
    SUM(class) AS fraud_count,
    ROUND(AVG(class) * 100, 2) AS fraud_rate
FROM transactions
GROUP BY 1
ORDER BY fraud_rate DESC;




SELECT 
    CAST(FLOOR(transaction_time / 3600) AS INTEGER) % 24 AS hour_of_day,
    COUNT(*) AS total_tx,
    SUM(class) AS fraud_tx,
    ROUND(SUM(class) * 1.0 / COUNT(*), 4) AS fraud_probability
FROM transactions
GROUP BY 1
ORDER BY hour_of_day;