-- Fraud Cases

SELECT
COUNT(*) AS Fraud_Cases
FROM fraud_transactions
WHERE is_fraud = 1;

-- Fraud Rate

SELECT
ROUND(
100.0 * SUM(is_fraud) / COUNT(*),
2
) AS Fraud_Rate_Percentage
FROM fraud_transactions;

-- Average Transaction Amount

SELECT
ROUND(
AVG(amount),
2
) AS Average_Transaction_Amount
FROM fraud_transactions;

-- Fraud Cases By Merchant Category

SELECT
merchant_category,
COUNT(*) AS Fraud_Cases
FROM fraud_transactions
WHERE is_fraud = 1
GROUP BY merchant_category
ORDER BY Fraud_Cases DESC;

-- Fraud Cases By Transaction Hour

SELECT
transaction_hour,
COUNT(*) AS Fraud_Cases
FROM fraud_transactions
WHERE is_fraud = 1
GROUP BY transaction_hour
ORDER BY Fraud_Cases DESC;
