USE RECAcademyBank;


GO
-- 1. Display all customers.
SELECT *
FROM   dbo.Customers;


GO
-- 2. Display all customers together with their account information.
-- (JOIN)
SELECT *
FROM   dbo.Customers AS c
       INNER JOIN
       dbo.Dispositions AS d
       ON c.CustomerID = d.CustomerID
       INNER JOIN
       dbo.Accounts AS a
       ON d.AccountID = a.AccountID;


GO
-- 3. Display all accounts together with their transaction history.
-- (JOIN)
SELECT *
FROM   dbo.Accounts AS a
       INNER JOIN
       dbo.Transactions AS t
       ON a.AccountID = t.AccountID;


GO
-- 4. Display all account owners (OWNER).
SELECT *
FROM   dbo.Customers AS c
       INNER JOIN
       dbo.Dispositions AS d
       ON c.CustomerID = d.CustomerID
WHERE  d.Type = 'OWNER';


GO
-- 5. Display all customers who have access to an account (DISPONENT).
SELECT *
FROM   dbo.Customers AS c
       INNER JOIN
       dbo.Dispositions AS d
       ON c.CustomerID = d.CustomerID
WHERE  d.Type = 'DISPONENT';


GO
-- 6. Find all accounts with a balance greater than 10,000.
SELECT *
FROM   dbo.Accounts
WHERE  Balance > 10000;


GO
-- 7. Display all deposit transactions.
SELECT *
FROM   dbo.Transactions
WHERE  TransactionType = 'DEPOSIT';


GO
-- 8. Display Michael jackson's account information and transaction history.
SELECT *
FROM   dbo.Customers AS c
       INNER JOIN
       dbo.Dispositions AS d
       ON c.CustomerID = d.CustomerID
       INNER JOIN
       dbo.Accounts AS a
       ON a.AccountID = d.AccountID
       INNER JOIN
       dbo.Transactions AS t
       ON a.AccountID = t.AccountID
WHERE  c.FirstName = 'Michael';

-- 9. Calculate the average transaction amount of Michael Jackson.
SELECT AVG(Amount) AS AverageTransactionAmount
FROM   dbo.Transactions
WHERE  TransactionID IN (SELECT TransactionID
                         FROM   dbo.Transactions AS t
                                INNER JOIN
                                dbo.Accounts AS a
                                ON t.AccountID = a.AccountID
                                INNER JOIN
                                dbo.Dispositions AS d
                                ON a.AccountID = d.AccountID
                                INNER JOIN
                                dbo.Customers AS c
                                ON d.CustomerID = c.CustomerID
                         WHERE  c.FirstName = 'Michael'
                                AND c.LastName = 'Jackson');

-- 10. Count how many accounts each customer is connected to.
SELECT   c.CustomerID,
         c.FirstName,
         c.LastName,
         COUNT(d.AccountID) AS NumberOfAccounts
FROM     dbo.Customers AS c
         INNER JOIN
         dbo.Dispositions AS d
         ON c.CustomerID = d.CustomerID
GROUP BY c.CustomerID, c.FirstName, c.LastName;

-- 11. Find the account with the highest balance. (tricky!!!)
SELECT a.AccountID,
       a.Balance,
       a.AccountType,
       c.FirstName,
       c.LastName
FROM   dbo.Accounts AS a
       INNER JOIN
       dbo.Dispositions AS d
       ON a.AccountID = d.AccountID
       INNER JOIN
       dbo.Customers AS c
       ON d.CustomerID = c.CustomerID
WHERE  a.Balance = (SELECT MAX(Balance)
                    FROM   dbo.Accounts);

-- 12. Display the most recent transactions first.
SELECT   *
FROM     dbo.Transactions
ORDER BY TransactionDate DESC;

-- 13. Find customers who do not have any cards.
SELECT c.CustomerID,
       c.FirstName,
       c.LastName
FROM   dbo.Customers AS c
WHERE  NOT EXISTS (SELECT 1
                   FROM   dbo.Dispositions AS d
                          INNER JOIN
                          dbo.Cards AS ca
                          ON d.DispositionID = ca.DispositionID
                   WHERE  d.CustomerID = c.CustomerID);


-- 14. VIEW: Display customers together with their account information.
-- Test the VIEW.
-- 15. STORED PROCEDURE: Display account information for a customer.