-- Fraud Rate Percentage

SELECT
ROUND(
100.0 * SUM(is_fraud) / COUNT(*),
2
) AS Fraud_Rate_Percentage
FROM fraud_transactions;

-- Average Transaction Amount

SELECT
ROUND(AVG(amount), 2) AS Average_Transaction_Amount
FROM fraud_transactions;

-- Transaction Count By Merchant Category

SELECT
merchant_category,
COUNT(*) AS Total_Transactions
FROM fraud_transactions
GROUP BY merchant_category
ORDER BY Total_Transactions DESC;
