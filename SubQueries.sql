/* SUBQUERIES
A subquery is a query written inside another SQL query.

It allows you to use the result of one query to perform another operation.*/
 /* Find accounts with balances greater than the average balance*/
 
 SELECT
    Account_ID,
    Account_Number,
    Balance

FROM accounts

WHERE Balance > (
    SELECT AVG(Balance)
    FROM accounts
);

/* Find transactions greater than the average transaction amount*/
SELECT
    Transaction_Number,
    Transaction_Type,
    Amount

FROM transactions

WHERE Amount > (
    SELECT AVG(Amount)
    FROM transactions
);
/* Find customers who have made transactions */
SELECT
    Cus_ID,
    F_Name,
    L_Name

FROM customers c

WHERE EXISTS (
    SELECT 1
    FROM transactions t
    WHERE t.Cus_ID = c.Cus_ID
);
/*Find the customer with the highest account balance*/
SELECT
    c.F_Name,
    c.L_Name,
    a.Account_Number,
    a.Balance

FROM customers c

INNER JOIN accounts a
ON c.Cus_ID = a.Cus_ID

WHERE a.Balance = (
    SELECT MAX(Balance)
    FROM accounts
);