

-- Creating cleaning table where we will insert our clean data


USE Telecom_Customer_Churn;
GO

CREATE TABLE dbo.Customers_Clean
(
    customerID VARCHAR(20) NOT NULL PRIMARY KEY,
    gender VARCHAR(10),
    SeniorCitizen BIT,
    Partner VARCHAR(3),
    Dependents VARCHAR(3),
    tenure INT,
    PhoneService VARCHAR(3),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(25),
    OnlineBackup VARCHAR(25),
    DeviceProtection VARCHAR(25),
    TechSupport VARCHAR(25),
    StreamingTV VARCHAR(25),
    StreamingMovies VARCHAR(25),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(3),
    PaymentMethod VARCHAR(40),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(3)
);
GO


-- Inserting Clean data into the Customer_Clean table

TRUNCATE TABLE dbo.Customers_Clean;
GO

INSERT INTO dbo.Customers_Clean
(
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    TotalCharges,
    Churn
)
SELECT
    NULLIF(LTRIM(RTRIM(customerID)), ''),
    NULLIF(LTRIM(RTRIM(gender)), ''),
    TRY_CONVERT(BIT, NULLIF(LTRIM(RTRIM(SeniorCitizen)), '')),
    NULLIF(LTRIM(RTRIM(Partner)), ''),
    NULLIF(LTRIM(RTRIM(Dependents)), ''),
    TRY_CONVERT(INT, NULLIF(LTRIM(RTRIM(tenure)), '')),
    NULLIF(LTRIM(RTRIM(PhoneService)), ''),
    NULLIF(LTRIM(RTRIM(MultipleLines)), ''),
    NULLIF(LTRIM(RTRIM(InternetService)), ''),
    NULLIF(LTRIM(RTRIM(OnlineSecurity)), ''),
    NULLIF(LTRIM(RTRIM(OnlineBackup)), ''),
    NULLIF(LTRIM(RTRIM(DeviceProtection)), ''),
    NULLIF(LTRIM(RTRIM(TechSupport)), ''),
    NULLIF(LTRIM(RTRIM(StreamingTV)), ''),
    NULLIF(LTRIM(RTRIM(StreamingMovies)), ''),
    NULLIF(LTRIM(RTRIM(Contract)), ''),
    NULLIF(LTRIM(RTRIM(PaperlessBilling)), ''),
    NULLIF(LTRIM(RTRIM(PaymentMethod)), ''),
    TRY_CONVERT(DECIMAL(10,2), NULLIF(LTRIM(RTRIM(MonthlyCharges)), '')),
    TRY_CONVERT(DECIMAL(10,2), NULLIF(LTRIM(RTRIM(TotalCharges)), '')),

    CASE
        WHEN UPPER(REPLACE(REPLACE(REPLACE(REPLACE(
            LTRIM(RTRIM(Churn)),
            CHAR(9), ''),
            CHAR(10), ''),
            CHAR(13), ''),
            CHAR(160), '')) = 'YES'
            THEN 'Yes'

        WHEN UPPER(REPLACE(REPLACE(REPLACE(REPLACE(
            LTRIM(RTRIM(Churn)),
            CHAR(9), ''),
            CHAR(10), ''),
            CHAR(13), ''),
            CHAR(160), '')) = 'NO'
            THEN 'No'

        ELSE NULL
    END

FROM dbo.Customers_Raw;
GO


SELECT *
FROM Customers_Clean