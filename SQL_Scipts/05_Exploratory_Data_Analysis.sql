-- =======================================================================================
-- Exploratory data analysis on the whole dataset


-- 1. How many total customers are present in the dataset?

USE Telecom_Customer_Churn

SELECT 
	COUNT(*) AS TotalCustomers
FROM Customers_Clean




-- 2. How many customers have churned, and how many have stayed?

SELECT 
	Churn,
	COUNT(*) AS TotalCustomers
FROM Customers_Clean
GROUP BY Churn




-- 3. What is the overall customer churn rate?

SELECT 
	COUNT(*) AS TotalCustomers,
	SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnedCustomers,
	CONCAT(CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) 
					* 100.0 / COUNT(*) AS DECIMAL(10,2)), '%') AS ChurnPercentage
FROM Customers_Clean






-- 4. What is the distribution of customers by gender?

SELECT 
	gender,
	COUNT(*) AS TotalCustomers,
	CONCAT(CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS DECIMAL(10,2)), '%') AS GenDestribution
FROM Customers_Clean
GROUP BY gender






-- 5. How many customers are senior citizens versus non-senior citizens?

SELECT 
	SeniorCitizen,
	COUNT(*) AS TotalCitezens
FROM Customers_Clean
GROUP BY SeniorCitizen





-- 6. How many customers have a partner, and how many do not?

SELECT 
	Partner,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY Partner





-- 7. How many customers have dependents, and how many do not?

SELECT 
	Dependents,
	COUNT(*) AS TotalDependents
FROM Customers_Clean
GROUP BY Dependents






-- 8. What is the average customer tenure in months?

SELECT 
	AVG(tenure) AS AverageCustomerTenure
FROM Customers_Clean






-- 9. What are the minimum and maximum customer tenure values?

SELECT 
	MIN(tenure) AS MinimumTenure,
	MAX(tenure) AS MaximumTenure
FROM Customers_Clean





-- 10. How many customers fall into each tenure group?

SELECT 
	CASE WHEN tenure BETWEEN 0 AND 12 THEN 'Teenager'
		 WHEN tenure BETWEEN 13 AND 30 THEN 'Adult'
		 WHEN tenure BETWEEN 31 AND 50 THEN 'Mature'
		 WHEN tenure BETWEEN 51 AND 72 THEN 'Elder'
	END AS Age_Group,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY CASE WHEN tenure BETWEEN 0 AND 12 THEN 'Teenager'
		 WHEN tenure BETWEEN 13 AND 30 THEN 'Adult'
		 WHEN tenure BETWEEN 31 AND 50 THEN 'Mature'
		 WHEN tenure BETWEEN 51 AND 72 THEN 'Elder'
	END







-- 11. How many customers subscribe to PhoneService?

SELECT 
	PhoneService,
	COUNT(*) AS TotalCount
FROM Customers_Clean
WHERE PhoneService = 'Yes'
GROUP BY PhoneService





-- 12. What is the distribution of customers across MultipleLines categories?

SELECT 
	MultipleLines,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY MultipleLines





-- 13. How many customers use DSL, Fiber optic, or have no internet service?

SELECT 
	InternetService,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY InternetService





-- 14. How many customers subscribe to OnlineSecurity?

SELECT 
	OnlineSecurity,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY OnlineSecurity






-- 15. How many customers subscribe to OnlineBackup?

SELECT 
	OnlineBackup,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY OnlineBackup





-- 16. How many customers have DeviceProtection?

SELECT 
	DeviceProtection,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY DeviceProtection






-- 17. How many customers subscribe to TechSupport?

SELECT 
	TechSupport,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY TechSupport





-- 18. What is the distribution of customers using StreamingTV and StreamingMovies?

SELECT 
	StreamingTV,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY StreamingTV

SELECT 
	StreamingMovies,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY StreamingMovies







-- 19. How many customers have month-to-month, one-year, and two-year contracts?

SELECT 
	Contract,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY Contract






-- 20. How many customers use paperless billing?

SELECT 
	PaperlessBilling,
	COUNT(*) AS TotalCount
FROM Customers_Clean
GROUP BY PaperlessBilling






-- 21. What is the distribution of customers across different payment methods?

SELECT 
	PaymentMethod,
	COUNT(*) AS TotalCount
FROM Customers_Clean	
GROUP BY PaymentMethod






-- 22. What are the minimum, maximum, and average MonthlyCharges?

SELECT 
	MIN(MonthlyCharges) AS MinimumMonthlyCharges,
	MAX(MonthlyCharges) AS MaximumMonthlyCharges,
	CAST(AVG(MonthlyCharges) AS DECIMAL(10,2)) AS AverageMonthlyCharges
FROM Customers_Clean






-- 23. What are the minimum, maximum, and average TotalCharges?

SELECT 
	MIN(TotalCharges) AS MinimumCharges,
	MAX(TotalCharges) AS MaximumCharges,
	CAST(AVG(TotalCharges) AS DECIMAL(10,2)) AS AverageCharges
FROM Customers_Clean






-- 24. What is the average MonthlyCharges for each InternetService category?

SELECT 
	InternetService,
	CAST(AVG(MonthlyCharges) AS DECIMAL(10,2)) AS AverageCharges
FROM Customers_Clean
GROUP BY InternetService
ORDER BY AverageCharges DESC





-- 25. What is the average MonthlyCharges for each Contract category?

SELECT 
	Contract,
	CAST(AVG(MonthlyCharges) AS DECIMAL(10,2)) AS AverageCharges
FROM Customers_Clean
GROUP BY Contract
ORDER BY AverageCharges DESC






-- 26. How do average TotalCharges differ across the tenure groups?

SELECT 
	CASE WHEN tenure BETWEEN 0 AND 12 THEN 'Teenager'
		 WHEN tenure BETWEEN 13 AND 30 THEN 'Adult'
		 WHEN tenure BETWEEN 31 AND 50 THEN 'Mature'
		 WHEN tenure BETWEEN 51 AND 72 THEN 'Elder'
	END AS Age_Group,
	COUNT(*) AS TotalCount,
	CAST(AVG(TotalCharges) AS DECIMAL(10,2)) AS AverageCharges
FROM Customers_Clean
GROUP BY CASE WHEN tenure BETWEEN 0 AND 12 THEN 'Teenager'
		 WHEN tenure BETWEEN 13 AND 30 THEN 'Adult'
		 WHEN tenure BETWEEN 31 AND 50 THEN 'Mature'
		 WHEN tenure BETWEEN 51 AND 72 THEN 'Elder'
	END








-- 27. What is the churn rate by gender?

SELECT 
	gender,
	COUNT(*) AS TotalCount,
	SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChrunCustomers,
	CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) AS ChrunRate
FROM Customers_Clean
GROUP BY gender






-- 28. What is the churn rate among senior citizens compared with non-senior citizens?

SELECT 
	SeniorCitizen,
	COUNT(*) AS TotalCount,
	SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCustomers,
	CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) AS SeniorRate
FROM Customers_Clean
GROUP BY SeniorCitizen






-- 29. Which Contract category has the highest churn rate?

SELECT 
	Contract,
	COUNT(*) AS TotalCount,
	SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCustomers,
	CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) AS ChurnRate
FROM Customers_Clean
GROUP BY Contract






-- 30. How does churn vary across InternetService categories?

SELECT 
	InternetService,
	COUNT(*) AS TotalCount,
	SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS ChurnCustomers,
	CAST(SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*) AS DECIMAL(10,2)) AS ChurnRate
FROM Customers_Clean
GROUP BY InternetService
ORDER BY ChurnRate DESC