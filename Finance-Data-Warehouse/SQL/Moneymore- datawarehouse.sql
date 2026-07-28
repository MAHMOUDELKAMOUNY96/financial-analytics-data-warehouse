CREATE DATABASE MoneyMore_DWH;
GO


CREATE TABLE Dim_Customers
(
    CustomerKey INT IDENTITY(1,1) PRIMARY KEY,

    CustomerID INT NOT NULL,

    FirstName NVARCHAR(100),
    LastName NVARCHAR(100),
    Email NVARCHAR(255),
    Phone NVARCHAR(20),
    DateOfBirth DATE,
    Gender NVARCHAR(20),
    NationalID NVARCHAR(20),
    City NVARCHAR(100),

    CreatedAt DATETIME
);

SELECT COUNT(*) 
FROM Dim_Customers;

SELECT COUNT(DISTINCT CustomerID) 
FROM Dim_Customers;

SELECT COUNT(DISTINCT CustomerID)
FROM Fact_Transactions;

SELECT CustomerID, COUNT(*)
FROM Dim_Customers
GROUP BY CustomerID
HAVING COUNT(*) > 1;

SELECT COUNT(DISTINCT CustomerID)
FROM Fact_Transactions;


CREATE TABLE Dim_Accounts
(
    AccountKey INT IDENTITY(1,1) PRIMARY KEY,

    AccountID INT NOT NULL,

    CustomerID INT,

    AccountType NVARCHAR(50),
    Balance DECIMAL(18,2),
    Currency NVARCHAR(10),
    Status NVARCHAR(30),

    CreatedAt DATETIME
);



CREATE TABLE Dim_Cards
(
    CardKey INT IDENTITY(1,1) PRIMARY KEY,

    CardID INT NOT NULL,

    AccountID INT,

    CardType NVARCHAR(50),
    Last4Digits NVARCHAR(4),
    ExpiryDate DATE,
    Status NVARCHAR(30)
);



CREATE TABLE Dim_Merchants
(
    MerchantKey INT IDENTITY(1,1) PRIMARY KEY,

    MerchantID INT NOT NULL,

    MerchantName NVARCHAR(255),
    CategoryID INT,
    City NVARCHAR(100)
);



CREATE TABLE Dim_Categories
(
    CategoryKey INT IDENTITY(1,1) PRIMARY KEY,

    CategoryID INT NOT NULL,

    CategoryName NVARCHAR(100)
);



CREATE TABLE Fact_Transactions
(
    TransactionKey INT IDENTITY(1,1) PRIMARY KEY,

    TransactionID INT NOT NULL,

    AccountID INT,
    MerchantID INT,
    CategoryID INT,

    Amount DECIMAL(18,2),

    TransactionType NVARCHAR(30),
    PaymentMethod NVARCHAR(30),

    TransactionDate DATETIME,

    Status NVARCHAR(30)
);


ALTER TABLE Fact_Transactions
ADD CustomerID INT;

UPDATE ft
SET ft.CustomerID = a.CustomerID
FROM Fact_Transactions ft
JOIN Dim_Accounts a
    ON ft.AccountID = a.AccountID;

ALTER TABLE Fact_Transactions
ADD CustomerID INT;






SELECT COUNT(*) FROM Fact_Transactions;
SELECT COUNT(*) FROM Dim_Customers;
SELECT COUNT(*) FROM Dim_Accounts;
SELECT COUNT(*) FROM Dim_Cards;
SELECT COUNT(*) FROM Dim_Merchants;
SELECT COUNT(*) FROM Dim_Categories;


SELECT MIN(TransactionDate), MAX(TransactionDate)
FROM Fact_Transactions;

select sum(amount) as total_sales
from Fact_Transactions





-------------Business Analytics Queries



--Total Transaction Amount
select sum(amount) as total_Transaction_amount
from Fact_Transactions


-- Total Number of Transactions

select count(*) as total_transactions
from Fact_Transactions

-- Average Transaction Amount
select AVG(amount) as average_transaction_amount
from Fact_Transactions




--Which categories do customers spend the most money on?


select sum(amount) as total_Transaction_amount ,c.CategoryName
from Fact_Transactions f
join Dim_Categories c
on f.CategoryID= c.CategoryID
WHERE F.TransactionType = 'Debit'
AND C.CategoryName <> 'Salary'
group by c.CategoryName
order by total_Transaction_amount desc



--Which merchants do customers spend the most money on?

select sum(amount)as total_Transaction_amount , m.MerchantName
from Dim_Merchants m join Fact_Transactions f
on f.MerchantID= M.MerchantID
group by m.MerchantName
order by total_Transaction_amount desc


--Which payment methods are most frequently used by customers, and what is the total transaction amount processed by each payment method?

SELECT
    PaymentMethod,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalTransactionAmount
FROM Fact_Transactions
GROUP BY PaymentMethod
ORDER BY TotalTransactions DESC;


--How many transactions were successful, pending, or failed?
 SELECT
    Status,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions
GROUP BY Status
ORDER BY TotalTransactions DESC; 


--How many customers are located in each city?
select count(*) as Totalcustomers,
City
from Dim_Customers
group by City
order by Totalcustomers desc


--What is the total balance for each account type (Checking vs. Saving)?
select AccountType , sum(Balance) as TotalBalance,
count(*) as TotalAccounts
from Dim_Accounts
group by AccountType
order by TotalBalance desc


--How does the total transaction amount change over time?
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalTransactionAmount
FROM Fact_Transactions
GROUP BY
    YEAR(TransactionDate),
    MONTH(TransactionDate)
ORDER BY
    TransactionYear,
    TransactionMonth;


--How many transactions are processed each day?
SELECT
    CAST(TransactionDate AS DATE) AS TransactionDay,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions
GROUP BY CAST(TransactionDate AS DATE)
ORDER BY TransactionDay;


--Which customers have the highest account balances?
select c.CustomerID,c.FirstName,
    c.LastName,
sum(a.Balance) as total_balance
from Dim_Customers c
join Dim_Accounts a
 ON c.CustomerID = a.CustomerID
 group by  c.CustomerID,FirstName,
    c.LastName
order by total_balance desc


--Which customers spend the most money?

--كل Transaction تخص Account  .   وكل  Account يخص Customer.

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    SUM(f.Amount) AS TotalCustomerSpending
FROM Fact_Transactions f
JOIN Dim_Accounts a
    ON f.AccountID = a.AccountID
JOIN Dim_Customers c
    ON a.CustomerID = c.CustomerID
WHERE f.TransactionType = 'Debit'
GROUP BY
    c.CustomerID,
    c.FirstName,
    c.LastName
ORDER BY TotalCustomerSpending DESC;


-- Which merchants have the highest average transaction value?
SELECT
    M.MerchantName,
    AVG(F.Amount) AS AverageTransactionAmount,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions F
JOIN Dim_Merchants M
    ON F.MerchantID = M.MerchantID
GROUP BY
    M.MerchantName
ORDER BY AverageTransactionAmount DESC;




  








---Views

--vw_TotalTransactionAmount
CREATE VIEW vw_TotalTransactionAmount AS
SELECT
    SUM(Amount) AS TotalTransactionAmount
FROM Fact_Transactions;

-- vw_TotalTransactions
CREATE VIEW vw_TotalTransactions AS
SELECT
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions;

--vw_AverageTransactionAmount
CREATE VIEW vw_AverageTransactionAmount AS
SELECT
    AVG(Amount) AS AverageTransactionAmount
FROM Fact_Transactions;

--Total Customers 
CREATE VIEW vw_TotalCustomers AS
SELECT
    COUNT(*) AS TotalCustomers
FROM Dim_Customers;



--Spending by Category
CREATE VIEW vw_CategorySpending AS
SELECT
    C.CategoryName,
    SUM(F.Amount) AS TotalSpending
FROM Fact_Transactions F
JOIN Dim_Categories C
    ON F.CategoryID = C.CategoryID
WHERE
    F.TransactionType = 'Debit'
    AND C.CategoryName <> 'Salary'
GROUP BY
    C.CategoryName;


--Payment Method Usage
CREATE VIEW vw_PaymentMethodUsage AS
SELECT
    PaymentMethod,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalTransactionAmount
FROM Fact_Transactions
GROUP BY
    PaymentMethod;

--transaction Status Distribution
CREATE VIEW vw_TransactionStatus AS
SELECT
    Status,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions
GROUP BY
    Status;

--Merchant Performance
CREATE VIEW vw_MerchantPerformance AS
SELECT
    M.MerchantName,
    COUNT(*) AS TotalTransactions,
    SUM(F.Amount) AS TotalTransactionAmount
FROM Fact_Transactions F
JOIN Dim_Merchants M
    ON F.MerchantID = M.MerchantID
GROUP BY
    M.MerchantName;

--Customer Distribution by City 
CREATE VIEW vw_CustomerDistributionByCity AS
SELECT
    City,
    COUNT(*) AS TotalCustomers
FROM Dim_Customers
GROUP BY
    City;

--Account Balance by Account Type
CREATE VIEW vw_AccountBalanceByType AS
SELECT
    AccountType,
    COUNT(*) AS TotalAccounts,
    SUM(Balance) AS TotalBalance
FROM Dim_Accounts
GROUP BY
    AccountType;

--Monthly Transaction Trend
CREATE VIEW vw_MonthlyTransactionTrend AS
SELECT
    YEAR(TransactionDate) AS TransactionYear,
    MONTH(TransactionDate) AS TransactionMonth,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalTransactionAmount
FROM Fact_Transactions
GROUP BY
    YEAR(TransactionDate),
    MONTH(TransactionDate)
ORDER BY
    TransactionYear DESC,
    TransactionMonth DESC;
--Daily Transaction Volume
CREATE VIEW vw_DailyTransactionVolume AS
SELECT
    CAST(TransactionDate AS DATE) AS TransactionDay,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions
GROUP BY
    CAST(TransactionDate AS DATE);

--Top Customers by Account Balance
CREATE VIEW vw_TopCustomersByBalance AS
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(A.Balance) AS TotalBalance
FROM Dim_Customers C
JOIN Dim_Accounts A
    ON C.CustomerID = A.CustomerID
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName;

--Top Spending Customers
CREATE VIEW vw_TopSpendingCustomers AS
SELECT
    C.CustomerID,
    C.FirstName,
    C.LastName,
    SUM(F.Amount) AS TotalCustomerSpending
FROM Fact_Transactions F
JOIN Dim_Accounts A
    ON F.AccountID = A.AccountID
JOIN Dim_Customers C
    ON A.CustomerID = C.CustomerID
WHERE
    F.TransactionType = 'Debit'
GROUP BY
    C.CustomerID,
    C.FirstName,
    C.LastName;

--Merchant Average Transaction Value
CREATE VIEW vw_MerchantAverageTransaction AS
SELECT
    M.MerchantName,
    AVG(F.Amount) AS AverageTransactionAmount,
    COUNT(*) AS TotalTransactions
FROM Fact_Transactions F
JOIN Dim_Merchants M
    ON F.MerchantID = M.MerchantID
GROUP BY
    M.MerchantName;




CREATE TABLE DimDate
(
    DateKey INT PRIMARY KEY,
    FullDate DATE NOT NULL,
    [Year] INT NOT NULL,
    QuarterNumber INT NOT NULL,
    QuarterName VARCHAR(2) NOT NULL,
    MonthNumber INT NOT NULL,
    MonthName VARCHAR(20) NOT NULL,
    MonthYear VARCHAR(20) NOT NULL,
    MonthSort INT NOT NULL,
    MonthDate DATE NOT NULL
);



INSERT INTO DimDate
(
    DateKey,
    FullDate,
    [Year],
    QuarterNumber,
    QuarterName,
    MonthNumber,
    MonthName,
    MonthYear,
    MonthSort,
    MonthDate
)
SELECT DISTINCT
    YEAR(TransactionDate) * 10000
        + MONTH(TransactionDate) * 100
        + DAY(TransactionDate)            AS DateKey,

    CAST(TransactionDate AS DATE)         AS FullDate,

    YEAR(TransactionDate)                 AS [Year],

    DATEPART(QUARTER, TransactionDate)    AS QuarterNumber,

    CONCAT('Q', DATEPART(QUARTER, TransactionDate))
                                           AS QuarterName,

    MONTH(TransactionDate)                AS MonthNumber,

    DATENAME(MONTH, TransactionDate)      AS MonthName,

    FORMAT(TransactionDate,'MMM yyyy')    AS MonthYear,

    YEAR(TransactionDate) * 100
        + MONTH(TransactionDate)          AS MonthSort,

    DATEFROMPARTS
    (
        YEAR(TransactionDate),
        MONTH(TransactionDate),
        1
    )                                     AS MonthDate

FROM Fact_Transactions;

