-- Fraud By Merchant Category

SELECT
merchant_category,
COUNT(*) AS Fraud_Cases
FROM fraud_transactions
WHERE is_fraud = 1
GROUP BY merchant_category
ORDER BY Fraud_Cases DESC;

-- Fraud By Foreign Transaction

SELECT
foreign_transaction,
COUNT(*) AS Fraud_Cases
FROM fraud_transactions
WHERE is_fraud = 1
GROUP BY foreign_transaction;

-- Average Device Trust Score By Fraud Status

SELECT
is_fraud,
ROUND(AVG(device_trust_score),2) AS Avg_Device_Trust_Score
FROM fraud_transactions
GROUP BY is_fraud;

-- Average Velocity By Fraud Status

SELECT
is_fraud,
ROUND(AVG(velocity_last_24h),2) AS Avg_Velocity
FROM fraud_transactions
GROUP BY is_fraud;
