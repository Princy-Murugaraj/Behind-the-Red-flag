-- 1. Overall fraud picture
SELECT
    COUNT(*) AS total_transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct,
    ROUND(AVG(TransactionAmt), 2) AS average_transaction_amount
FROM train_transaction;

-- 2. Fraud rate by product
SELECT
    ProductCD,
    COUNT(*) AS transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM train_transaction
GROUP BY ProductCD
ORDER BY fraud_rate_pct DESC;

-- 3. Fraud rate by card type / category
SELECT
    card4,
    card6,
    COUNT(*) AS transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM train_transaction
GROUP BY card4, card6
HAVING COUNT(*) >= 100
ORDER BY fraud_rate_pct DESC;

-- 4. Compare transaction amount bands
WITH bands AS (
    SELECT *,
        CASE
            WHEN TransactionAmt < 25 THEN 'Under 25'
            WHEN TransactionAmt < 100 THEN '25 to under 100'
            WHEN TransactionAmt < 250 THEN '100 to under 250'
            WHEN TransactionAmt < 500 THEN '250 to under 500'
            ELSE '500 and above'
        END AS amount_band
    FROM train_transaction
)
SELECT amount_band, COUNT(*) AS transactions, SUM(isFraud) AS fraud_transactions,
       ROUND(100.0 * SUM(isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM bands
GROUP BY amount_band
ORDER BY MIN(TransactionAmt);

-- 5. Does identity/device information exist?
SELECT
    CASE WHEN i.TransactionID IS NULL THEN 'No identity row'
         ELSE 'Identity row available' END AS identity_availability,
    COUNT(*) AS transactions,
    SUM(t.isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(t.isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM train_transaction t
LEFT JOIN train_identity i USING (TransactionID)
GROUP BY 1
ORDER BY 1;

-- 6. Device type patterns (identity coverage only)
SELECT
    i.DeviceType,
    COUNT(*) AS transactions,
    SUM(t.isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(t.isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM train_transaction t
JOIN train_identity i USING (TransactionID)
GROUP BY i.DeviceType
ORDER BY fraud_rate_pct DESC NULLS LAST;

-- 7. Email-domain patterns; suppress tiny groups to avoid over-reading noise
SELECT
    P_emaildomain,
    COUNT(*) AS transactions,
    SUM(isFraud) AS fraud_transactions,
    ROUND(100.0 * SUM(isFraud) / NULLIF(COUNT(*), 0), 2) AS fraud_rate_pct
FROM train_transaction
GROUP BY P_emaildomain
HAVING COUNT(*) >= 500
ORDER BY fraud_rate_pct DESC
LIMIT 20;

-- 8. Data quality: missingness for selected fields
SELECT
    COUNT(*) AS rows,
    COUNT(*) FILTER (WHERE TransactionAmt IS NULL) AS missing_amount,
    COUNT(*) FILTER (WHERE ProductCD IS NULL) AS missing_product,
    COUNT(*) FILTER (WHERE card4 IS NULL) AS missing_card4,
    COUNT(*) FILTER (WHERE P_emaildomain IS NULL) AS missing_email_domain
FROM train_transaction;
