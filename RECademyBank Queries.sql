USE RECAcademyBank;


GO
-- -- 1. Display all customers.
-- SELECT *
-- FROM   dbo.Customers;
-- GO
-- -- 2. Display all accounts.
-- SELECT *
-- FROM   dbo.Accounts;
-- GO
-- -- 3. Display all transactions.
-- SELECT *
-- FROM   dbo.Transactions;
-- GO
-- -- 4. Display all cards.
-- SELECT *
-- FROM   dbo.Cards;
-- GO
-- -- 5. Display all customers together with their account information.
-- -- (JOIN)
-- SELECT *
-- FROM   dbo.Customers AS c
--        JOIN
--        dbo.Dispositions AS d
--        ON c.CustomerID = d.CustomerID
--        JOIN
--        dbo.Accounts AS a
--        ON d.AccountID = a.AccountID;
-- -- 6. Display all accounts together with their transaction history.
-- -- (JOIN)
-- SELECT *
-- FROM dbo.Accounts AS a
-- JOIN dbo.Transactions AS t
--     ON a.AccountID = t.AccountID;
-- GO
-- 7. Display all account owners (OWNER).
-- SELECT *
-- FROM dbo.Customers AS c
-- JOIN dbo.Dispositions AS d
--     ON c.CustomerID = d.CustomerID
-- WHERE d.Type = 'OWNER';
-- GO
-- 8. Display all customers who have access to an account (DISPONENT).
SELECT *
FROM   dbo.Customers AS c
       INNER JOIN
       dbo.Dispositions AS d
       ON c.CustomerID = d.CustomerID
WHERE  d.Type = 'DISPONENT';


-- 9. Find all accounts with a balance greater than 10,000.
-- 10. Display all deposit transactions.
-- 11. Display all withdrawal transactions.
-- 12. Calculate the average transaction amount.
-- 13. Count how many accounts each customer is connected to.
-- 14. Find the account with the highest balance.
-- 15. Display the most recent transactions first.
-- 16. Find customers who do not have any cards.
-- 17. Count the total number of transactions for each account.
-- 18. Find customers who have more than one account.
-- 19. Calculate the total deposit amount for each account.
-- 20. Display customers together with their cards and card types.
-- (JOIN)
--21.Display Michael's account information and transaction history.
-- SELECT *
-- FROM dbo.Customers AS c
-- JOIN dbo.Dispositions AS d
--     ON c.CustomerID = d.CustomerID
-- JOIN dbo.Accounts AS a
--     ON a.AccountID = d.AccountID
-- JOIN dbo.Transactions AS t
--     ON a.AccountID = t.AccountID
-- WHERE c.FirstName = 'Michael';