USE RECAcademyBank;


GO
INSERT  INTO dbo.Customers (
    FirstName,
    LastName,
    Gender,
    Address,
    DateOfBirth,
    PersonalNumber,
    ContactInformation
)
VALUES                     ('Michael', 'Jackson', 'Male', 'Indiana', '1958-08-29', '195808290001', 'michael.jackson@gmail.com'),
                           ('Post', 'Malone', 'Male', 'New York', '1989-12-13', '198912130002', 'post.malone@gmail.com'),
                           ('Jungkook', 'Jeon', 'Male', 'Busan', '1997-09-01', '199709010003', 'jungkook.jeon@gmail.com'),
                           ('Justin', 'Bieber', 'Male', 'Ontario', '1994-03-01', '199403010004', 'justin.bieber@gmail.com'),
                           ('Rihanna', 'Fenty', 'Female', 'Barbados', '1988-02-20', '198802200005', 'rihanna.fenty@gmail.com'),
                           ('Benjamin', 'Ingrosso', 'Male', 'Stockholm', '1997-09-14', '199709140006', 'benjamin.ingrosso@gmail.com'),
                           ('Bruno', 'Mars', 'Male', 'Honolulu', '1985-10-08', '198510080007', 'bruno.mars@gmail.com'),
                           ('Ariana', 'Grande', 'Female', 'Florida', '1993-06-26', '199306260008', 'ariana.grande@gmail.com'),
                           ('Ed', 'Sheeran', 'Male', 'Halifax', '1991-02-17', '199102170009', 'ed.sheeran@gmail.com'),
                           ('Lady', 'Gaga', 'Female', 'New York', '1986-03-28', '198603280010', 'lady.gaga@gmail.com');


GO
INSERT  INTO dbo.Accounts (
    Balance,
    AccountType
)
VALUES                    (15000.00, 'CHECKING'),
                          (25000.00, 'SAVINGS'),
                          (8500.00, 'CHECKING'),
                          (32000.00, 'SAVINGS'),
                          (12000.00, 'CHECKING'),
                          (45000.00, 'SAVINGS'),
                          (6700.00, 'CHECKING'),
                          (18000.00, 'SAVINGS'),
                          (9500.00, 'CHECKING'),
                          (50000.00, 'SAVINGS'),
                          (5000.00, 'SAVINGS');


GO
INSERT  INTO dbo.Dispositions (
    AccountID,
    CustomerID,
    Type
)
VALUES                        (1, 1, 'OWNER'),
                              (2, 2, 'OWNER'),
                              (3, 3, 'DISPONENT'),
                              (4, 4, 'OWNER'),
                              (5, 5, 'OWNER'),
                              (6, 6, 'OWNER'),
                              (7, 7, 'OWNER'),
                              (8, 8, 'OWNER'),
                              (9, 9, 'OWNER'),
                              (10, 10, 'OWNER'),
                              (11, 1, 'OWNER');


GO
INSERT  INTO dbo.Transactions (
    FromAccountID,
    ToAccountID,
    TransactionType,
    Amount,
    TransactionDate,
    Description
)
VALUES                        (NULL, 1, 'DEPOSIT', 1500.00, '2026-11-01 09:15:00', 'Cash deposit'),
                              (NULL, 2, 'DEPOSIT', 2500.00, '2026-11-02 10:30:00', 'Salary deposit'),
                              (3, NULL, 'WITHDRAWAL', 500.00, '2026-11-03 11:20:00', 'ATM withdrawal'),
                              (4, NULL, 'WITHDRAWAL', 300.00, '2026-11-04 12:10:00', 'Cash withdrawal'),
                              (1, 2, 'TRANSFER', 1000.00, '2026-11-05 13:00:00', 'Account transfer'),
                              (NULL, 5, 'DEPOSIT', 3500.00, '2026-11-06 09:45:00', 'Cash deposit'),
                              (6, NULL, 'WITHDRAWAL', 750.00, '2026-11-07 14:15:00', 'ATM withdrawal'),
                              (7, 8, 'TRANSFER', 1200.00, '2026-11-08 15:30:00', 'Account transfer'),
                              (NULL, 9, 'DEPOSIT', 2000.00, '2026-11-09 10:00:00', 'Cash deposit'),
                              (10, NULL, 'WITHDRAWAL', 450.00, '2026-11-10 11:30:00', 'Cash withdrawal'),
                              (2, 3, 'TRANSFER', 800.00, '2026-11-11 12:45:00', 'Account transfer'),
                              (NULL, 4, 'DEPOSIT', 4200.00, '2026-11-12 09:20:00', 'Salary deposit'),
                              (5, NULL, 'WITHDRAWAL', 600.00, '2026-11-13 13:10:00', 'ATM withdrawal'),
                              (6, 7, 'TRANSFER', 1500.00, '2026-11-14 14:00:00', 'Account transfer'),
                              (NULL, 8, 'DEPOSIT', 1800.00, '2026-11-15 10:40:00', 'Cash deposit'),
                              (9, NULL, 'WITHDRAWAL', 350.00, '2026-11-16 11:15:00', 'Cash withdrawal'),
                              (10, 1, 'TRANSFER', 2200.00, '2026-11-17 12:30:00', 'Account transfer'),
                              (NULL, 3, 'DEPOSIT', 2700.00, '2026-11-18 09:50:00', 'Cash deposit'),
                              (4, NULL, 'WITHDRAWAL', 900.00, '2026-11-19 15:20:00', 'ATM withdrawal'),
                              (8, 5, 'TRANSFER', 1100.00, '2026-11-20 16:00:00', 'Account transfer');


GO
INSERT  INTO dbo.Cards (
    DispositionID,
    CardType,
    IssuedDate,
    ExpiryYear,
    ExpiryMonth,
    CVV2,
    CardNumber
)
VALUES                 (1, 'DEBIT', '2025-01-10', 2030, 1, '123', '90000000000000000001'),
                       (2, 'CREDIT', '2025-02-10', 2030, 2, '234', '90000000000000000002'),
                       (3, 'DEBIT', '2025-03-10', 2030, 3, '345', '90000000000000000003'),
                       (4, 'CREDIT', '2025-04-10', 2030, 4, '456', '90000000000000000004'),
                       (5, 'DEBIT', '2025-05-10', 2030, 5, '567', '90000000000000000005'),
                       (6, 'CREDIT', '2025-06-10', 2030, 6, '678', '90000000000000000006'),
                       (7, 'DEBIT', '2025-07-10', 2030, 7, '789', '90000000000000000007'),
                       (8, 'CREDIT', '2025-08-10', 2030, 8, '890', '90000000000000000008'),
                       (9, 'DEBIT', '2025-09-10', 2030, 9, '901', '90000000000000000009');