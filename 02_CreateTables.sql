USE RECAcademyBank;


GO
CREATE TABLE dbo.Customers (
    CustomerID         INT            IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    FirstName          NVARCHAR (100) NOT NULL,
    LastName           NVARCHAR (100) NOT NULL,
    Gender             NVARCHAR (10)  NOT NULL,
    Address            NVARCHAR (200) NULL,
    DateOfBirth        DATE           NOT NULL,
    PersonalNumber     NVARCHAR (12)  NOT NULL UNIQUE,
    ContactInformation NVARCHAR (100) NULL,
    CONSTRAINT CK_Customers_Gender CHECK (Gender IN ('Male', 'Female', 'Other'))
);


GO
CREATE TABLE dbo.Accounts (
    AccountID   INT             IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    Balance     DECIMAL (15, 2) DEFAULT (0) NOT NULL,
    CreatedDate DATE            DEFAULT (GETDATE()) NOT NULL,
    IsActive    BIT             DEFAULT (1) NOT NULL,
    AccountType NVARCHAR (20)   NOT NULL,
    CONSTRAINT CK_Accounts_Balance CHECK (Balance >= 0),
    CONSTRAINT CK_Accounts_AccountType CHECK (AccountType IN ('CHECKING', 'SAVINGS'))
);


GO
CREATE TABLE dbo.Dispositions (
    DispositionID INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    AccountID     INT           NOT NULL,
    CustomerID    INT           NOT NULL,
    Type          NVARCHAR (20) NOT NULL,
    CONSTRAINT UQ_Dispositions_Account_Customer UNIQUE (AccountID, CustomerID),
    CONSTRAINT CK_Dispositions_Type CHECK (Type IN ('OWNER', 'DISPONENT')),
    CONSTRAINT FK_Dispositions_Accounts FOREIGN KEY (AccountID) REFERENCES dbo.Accounts (AccountID),
    CONSTRAINT FK_Dispositions_Customers FOREIGN KEY (CustomerID) REFERENCES dbo.Customers (CustomerID)
);


GO
CREATE TABLE dbo.Transactions (
    TransactionID   INT             IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    FromAccountID   INT             NULL,
    ToAccountID     INT             NULL,
    TransactionType NVARCHAR (20)   NOT NULL,
    Amount          DECIMAL (15, 2) NOT NULL,
    TransactionDate DATETIME2       DEFAULT (SYSDATETIME()) NOT NULL,
    Description     NVARCHAR (100)  NULL,
    CONSTRAINT CK_Transactions_Type CHECK (TransactionType IN ('DEPOSIT', 'WITHDRAWAL', 'TRANSFER')),
    CONSTRAINT CK_Transactions_Amount CHECK (Amount > 0),
    CONSTRAINT CK_Transactions_Accounts CHECK ((TransactionType = 'DEPOSIT'
                                                AND FromAccountID IS NULL
                                                AND ToAccountID IS NOT NULL)
                                               OR (TransactionType = 'WITHDRAWAL'
                                                   AND FromAccountID IS NOT NULL
                                                   AND ToAccountID IS NULL)
                                               OR (TransactionType = 'TRANSFER'
                                                   AND FromAccountID IS NOT NULL
                                                   AND ToAccountID IS NOT NULL
                                                   AND FromAccountID <> ToAccountID)),
    CONSTRAINT FK_Transactions_FromAccount FOREIGN KEY (FromAccountID) REFERENCES dbo.Accounts (AccountID),
    CONSTRAINT FK_Transactions_ToAccount FOREIGN KEY (ToAccountID) REFERENCES dbo.Accounts (AccountID)
);


GO
CREATE TABLE dbo.Cards (
    CardID        INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    DispositionID INT           NOT NULL,
    CardType      NVARCHAR (20) NOT NULL,
    IssuedDate    DATE          NOT NULL,
    ExpiryYear    SMALLINT      NOT NULL,
    ExpiryMonth   TINYINT       NOT NULL,
    CVV2          NVARCHAR (4)  NOT NULL,
    CardNumber    NVARCHAR (20) NOT NULL UNIQUE,
    IsActive      BIT           DEFAULT (1) NOT NULL,
    CONSTRAINT CK_Cards_CardType CHECK (CardType IN ('DEBIT', 'CREDIT')),
    CONSTRAINT CK_Cards_ExpiryYear CHECK (ExpiryYear BETWEEN 2000 AND 2099),
    CONSTRAINT CK_Cards_ExpiryMonth CHECK (ExpiryMonth BETWEEN 1 AND 12),
    CONSTRAINT FK_Cards_Dispositions FOREIGN KEY (DispositionID) REFERENCES dbo.Dispositions (DispositionID)
);