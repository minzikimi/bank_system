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
                          (50000.00, 'SAVINGS');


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
                              (10, 10, 'OWNER');


GO
INSERT  INTO dbo.Transactions (
    AccountID,
    TransactionType,
    Amount,
    Description
)
VALUES                        (1, 'DEPOSIT', 5000.00, 'Salary payment'),
                              (2, 'DEPOSIT', 2500.00, 'Monthly savings'),
                              (3, 'WITHDRAWAL', 500.00, 'Cash withdrawal'),
                              (4, 'TRANSFER', 1200.00, 'Money transfer'),
                              (5, 'DEPOSIT', 3000.00, 'Salary payment'),
                              (6, 'WITHDRAWAL', 750.00, 'Online shopping'),
                              (7, 'TRANSFER', 900.00, 'Payment transfer'),
                              (8, 'DEPOSIT', 1800.00, 'Monthly income'),
                              (9, 'WITHDRAWAL', 300.00, 'ATM withdrawal'),
                              (10, 'DEPOSIT', 4500.00, 'Salary payment');
    -- Additional 10 transactions
    (1, 'DEPOSIT', 2500.00, '2026-01-20 09:30:00', 'Additional salary payment'),
    (1, 'WITHDRAWAL', 500.00, '2026-01-21 14:15:00', 'ATM withdrawal'),
    (2, 'DEPOSIT', 3000.00, '2026-01-22 10:00:00', 'Additional savings'),
    (2, 'WITHDRAWAL', 250.00, '2026-01-23 16:20:00', 'Online purchase'),
    (3, 'DEPOSIT', 1500.00, '2026-01-24 08:45:00', 'Cash deposit'),
    (3, 'WITHDRAWAL', 400.00, '2026-01-25 12:30:00', 'Grocery shopping'),
    (4, 'DEPOSIT', 5000.00, '2026-01-26 11:00:00', 'Salary payment'),
    (4, 'WITHDRAWAL', 800.00, '2026-01-27 17:10:00', 'Rent payment'),
    (5, 'DEPOSIT', 2000.00, '2026-01-28 09:00:00', 'Monthly deposit'),
    (5, 'WITHDRAWAL', 350.00, '2026-01-29 13:40:00', 'Card payment');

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
        

