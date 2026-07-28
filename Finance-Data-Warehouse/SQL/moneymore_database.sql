CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    Email NVARCHAR(100) UNIQUE,
    Phone NVARCHAR(20),
    DateOfBirth DATE,
    Gender NVARCHAR(10),
    NationalID NVARCHAR(20),
    City NVARCHAR(50),
    CreatedAt DATETIME DEFAULT GETDATE()
);

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(50)
);


CREATE TABLE Merchants (
    MerchantID INT IDENTITY(1,1) PRIMARY KEY,
    MerchantName NVARCHAR(100),
    CategoryID INT,
    City NVARCHAR(50),

    FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);


CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    AccountType NVARCHAR(30),
    Balance DECIMAL(18,2),
    Currency NVARCHAR(10),
    Status NVARCHAR(20),
    CreatedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);


CREATE TABLE Cards (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    CardType NVARCHAR(20),
    Last4Digits CHAR(4),
    ExpiryDate DATE,
    Status NVARCHAR(20),

    FOREIGN KEY (AccountID)
        REFERENCES Accounts(AccountID)
);


CREATE TABLE Transactions (
    TransactionID BIGINT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    MerchantID INT,
    CategoryID INT,
    Amount DECIMAL(18,2),
    TransactionType NVARCHAR(20),
    PaymentMethod NVARCHAR(20),
    TransactionDate DATETIME,
    Status NVARCHAR(20),

    FOREIGN KEY (AccountID)
        REFERENCES Accounts(AccountID),

    FOREIGN KEY (MerchantID)
        REFERENCES Merchants(MerchantID),

    FOREIGN KEY (CategoryID)
        REFERENCES Categories(CategoryID)
);


select count(*) from Transactions
select count(*) from Cards
select count(*) from Accounts
select count(*) from Categories
select count(*) from Merchants