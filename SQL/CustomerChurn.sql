SELECT * FROM [dbo].[TelcoCustomerChurn]

SELECT tenure, COUNT(*) AS CustomerCount
FROM [TelcoCustomerChurn]
GROUP BY tenure
ORDER BY CustomerCount DESC ;

SELECT
    COUNT(*) AS TotalCustomer,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCustomer,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS ChurnRate
FROM TelcoCustomerChurn;

SELECT churn, tenure, COUNT(*) AS CustomerTenure
FROM [TelcoCustomerChurn] WHERE churn = 'Yes'
GROUP BY churn, tenure
ORDER BY churn, tenure;

SELECT churn, contract, COUNT(*) AS CustomerChurn
FROM [TelcoCustomerChurn]
GROUP BY churn, contract
ORDER BY churn, contract;

SELECT contract, COUNT(*) AS CustomerChurn,
SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCount,
ROUND (100.0 * SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT (*), 2) AS RateChurn
FROM [TelcoCustomerChurn]
GROUP BY contract
ORDER BY RateChurn DESC;

SELECT churn, InternetService, COUNT(*) AS CustomerInternetService
FROM [TelcoCustomerChurn]
GROUP BY churn, InternetService
ORDER BY churn, InternetService;

SELECT InternetService, COUNT(*) AS CustomerInternetService,
SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCount,
ROUND (100.0 * SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT (*), 2) AS RateChurn
FROM [TelcoCustomerChurn]
GROUP BY InternetService
ORDER BY RateChurn DESC;

SELECT churn, MonthlyCharges, COUNT(*) AS #ChurnByMonthlyCharges
FROM [TelcoCustomerChurn] WHERE MonthlyCharges > 80 AND churn = 'Yes'
GROUP BY churn, MonthlyCharges
ORDER BY churn, MonthlyCharges;

SELECT COUNT(*) AS ChurnCustomerAbove80
FROM TelcoCustomerChurn
WHERE Churn = 'Yes'
AND MonthlyCharges > 80;

SELECT TechSupport, COUNT(*) AS TechSupportService,
SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCount,
ROUND (100.0 * SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT (*), 2) AS RateChurn
FROM [TelcoCustomerChurn]
GROUP BY TechSupport
ORDER BY RateChurn DESC;

SELECT OnlineSecurity, COUNT(*) AS OnlineSecurityService,
SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCount,
ROUND (100.0 * SUM (CASE WHEN churn = 'Yes' THEN 1 ELSE 0 END) / COUNT (*), 2) AS RateChurn
FROM [TelcoCustomerChurn]
GROUP BY OnlineSecurity
ORDER BY RateChurn DESC;