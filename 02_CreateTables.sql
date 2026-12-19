USE RECAcademyBank;


GO
CREATE TABLE Dispositions (
    DispositionID INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    AccountID     INT           NOT NULL,
    CustomerID    INT           NOT NULL,
    Type          NVARCHAR (20) NOT NULL CHECK (Type IN ('OWNER', 'DISPONENT')),
    CONSTRAINT UQ_Dispositions_Account_Customer UNIQUE (AccountID, CustomerID),
    FOREIGN KEY (AccountID) REFERENCES Accounts (AccountID),
    FOREIGN KEY (CustomerID) REFERENCES Customer (CustomerID)
);


GO
CREATE TABLE Card (
    CardID        INT           IDENTITY (1, 1) NOT NULL PRIMARY KEY,
    DispositionID INT           NOT NULL,
    CardType      NVARCHAR (20) NOT NULL CHECK (CardType IN ('DEBIT', 'CREDIT')),
    IssuedDate    DATE          NOT NULL,
    ExpiryYear    SMALLINT      NOT NULL CHECK (ExpiryYear >= 2026),
    ExpiryMonth   TINYINT       NOT NULL CHECK (ExpiryMonth BETWEEN 1 AND 12),
    CVV2          NVARCHAR (4)  NOT NULL,
    CardNumber    NVARCHAR (20) NOT NULL UNIQUE,
    IsActive      BIT           DEFAULT (1) NOT NULL,
    FOREIGN KEY (DispositionID) REFERENCES Dispositions (DispositionID)
);