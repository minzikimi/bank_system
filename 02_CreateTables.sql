USE RECAcademyBank;


GO
CREATE TABLE Customer (
    CustomerID         INT            IDENTITY (1, 1) PRIMARY KEY,
    FirstName          NVARCHAR (100) NOT NULL,
    LastName           NVARCHAR (100) NOT NULL,
    Gender             NVARCHAR (10)  NOT NULL CHECK (Gender IN ('Male', 'Female', 'Other')),
    Address            NVARCHAR (200) NULL,
    DateOfBirth        DATE           NOT NULL,
    PersonalNumber     NVARCHAR (12)  NOT NULL UNIQUE,
    ContactInformation NVARCHAR (100) NULL
);