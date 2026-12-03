-- ==============================================================================
-- Here we will do data profiling for all the columns to check wether we have
-- any inconsistencies in our data.

-- ====================================================================================
-- Checking customerID column

SELECT 
	customerID,
	COUNT(*) AS Total_Cusomters
FROM Customers_Raw
GROUP BY customerID
HAVING COUNT(*) > 1

SELECT 
	COUNT(DISTINCT customerID) AS UniqueIds,
	COUNT(*) AS TotalCustomers
FROM Customers_Raw




-- ====================================================================================
-- Checking gender column

SELECT 
	gender,
	COUNT(*) AS TotalGender
FROM Customers_Raw
GROUP BY gender


SELECT *
FROM Customers_Raw
WHERE gender IS NULL OR gender = ''

SELECT *
FROM Customers_Raw
WHERE gender != TRIM(gender)





-- ====================================================================================
-- Checking SeniorCitizen column

SELECT 
	SeniorCitizen,
	COUNT(*) AS Total_Citezenz
FROM Customers_Raw
GROUP BY SeniorCitizen
ORDER BY Total_Citezenz 

SELECT *
FROM Customers_Raw
WHERE SeniorCitizen 
	NOT IN ('0','1')
	OR SeniorCitizen IS NULL 
	OR SeniorCitizen!= TRIM(SeniorCitizen)





-- ====================================================================================
-- Checking Partner column

SELECT 
	Partner,
	COUNT(*) AS Total_Partnere
FROM Customers_Raw
GROUP BY Partner

SELECT *
FROM Customers_Raw
WHERE Partner IS NULL OR Partner = '' OR Partner != TRIM(Partner)





-- ====================================================================================
-- Checking Dependents column

SELECT 
	DISTINCT Dependents
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE Dependents IS NULL OR Dependents ='' OR Dependents != TRIM(Dependents)

SELECT 
	Dependents,
	COUNT(*) AS TotalDependents
FROM Customers_Raw
GROUP BY Dependents






-- ====================================================================================
-- Checking tenure column

SELECT 
	tenure,
	COUNT(*) AS TotalTenure
FROM Customers_Raw
GROUP BY tenure
ORDER BY tenure

SELECT *
FROM Customers_Raw
WHERE tenure IS NULL OR tenure = '' OR tenure != TRIM(tenure)


SELECT 
	MIN(TRY_CONVERT(INT,tenure)) AS MinimumTenure,
	MAX(TRY_CONVERT(INT,tenure)) AS MaximumTenure,
	AVG(TRY_CONVERT(INT,tenure)) AS AverageTenure
FROM Customers_Raw




-- ====================================================================================
-- Checking PhoneService column

SELECT 
	DISTINCT PhoneService
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE PhoneService IS NULL OR PhoneService = '' OR PhoneService != TRIM(PhoneService)

SELECT
	PhoneService,
	COUNT(*) AS TotalCount
FROM Customers_Raw
GROUP BY PhoneService




-- ====================================================================================
-- Checking MultipleLines column

SELECT 
	DISTINCT MultipleLines
FROM Customers_Raw

SELECT 
	MultipleLines,
	COUNT(*) AS TotalCount
FROM Customers_Raw
GROUP BY MultipleLines

SELECT *
FROM Customers_Raw
WHERE MultipleLines IS NULL OR MultipleLines ='' OR MultipleLines != TRIM(MultipleLines)






-- ====================================================================================
-- Checking InternetService column

SELECT 
	DISTINCT InternetService
FROM Customers_Raw

SELECT 
	InternetService,
	COUNT(*) AS TotalCount
FROM Customers_Raw
GROUP BY InternetService

SELECT *
FROM Customers_Raw
WHERE InternetService IS NULL OR InternetService = '' OR InternetService != TRIM(InternetService)




-- ====================================================================================
-- Checking OnlineSecurity column

SELECT 
	DISTINCT OnlineSecurity
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE OnlineSecurity IS NULL OR OnlineSecurity ='' OR OnlineSecurity != TRIM(OnlineSecurity)






-- ====================================================================================
-- Checking OnlineBackup column

SELECT 
	DISTINCT OnlineBackup
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE OnlineBackup IS NULL OR OnlineBackup ='' OR OnlineBackup != TRIM(OnlineBackup)





-- ====================================================================================
-- Checking DeviceProtection column

SELECT 
	DISTINCT DeviceProtection
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE DeviceProtection IS NULL OR DeviceProtection ='' OR DeviceProtection != TRIM(DeviceProtection)




-- ====================================================================================
-- Checking Contract column

SELECT 
	DISTINCT Contract
FROM Customers_Raw

SELECT *
FROM Customers_Raw
WHERE Contract IS NULL OR Contract ='' OR Contract != TRIM(Contract)






-- ====================================================================================
-- Checking PaymentMethod column

SELECT 
	DISTINCT PaymentMethod
FROM Customers_Raw

SELECT 
	PaymentMethod,
	COUNT(*) AS TotalCount
FROM Customers_Raw
GROUP BY PaymentMethod

SELECT 
	PaymentMethod
FROM Customers_Raw
WHERE PaymentMethod IS NULL OR PaymentMethod ='' OR PaymentMethod != TRIM(PaymentMethod)





-- ====================================================================================
-- Checking PaymentMethod column

SELECT *
FROM Customers_Raw
WHERE MonthlyCharges IS NULL OR MonthlyCharges ='' 

SELECT *
FROM Customers_Raw
WHERE TRY_CONVERT(DECIMAL(10,2),MonthlyCharges) < = 0

SELECT
    MIN(TRY_CONVERT(DECIMAL(10,2), MonthlyCharges)) AS Minimum_Charges,
    MAX(TRY_CONVERT(DECIMAL(10,2), MonthlyCharges)) AS Maximum_Charges,
    CAST(AVG(TRY_CONVERT(DECIMAL(10,2), MonthlyCharges)) AS DECIMAL(10,2)) AS Average_Charges
FROM dbo.Customers_Raw


