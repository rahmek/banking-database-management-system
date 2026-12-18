USE bank_db;
/* . JOINs AND RELATIONSHIPS
A JOIN allows you to retrieve related information from two or more tables.
/*A. INNER JOIN*/

SELECT
    c.Cus_ID,
    c.Cus_Number,
    c.F_Name,
    c.L_Name,
    a.Account_Number,
    a.Balance,
    a.Account_Status

FROM customers c

INNER JOIN accounts a
ON c.Cus_ID = a.Cus_ID;
/*C. RIGHT JOIN*/
SELECT
    c.F_Name,
    c.L_Name,
    a.Account_Number,
    a.Balance

FROM customers c

RIGHT JOIN accounts a
ON c.Cus_ID = a.Cus_ID;
-- D. Multiple Table JOIN--
SELECT
    c.Cus_ID,
    c.F_Name,
    c.L_Name,
    a.Account_Number,
    a.Balance,
    t.Transaction_Number,
    t.Transaction_Type,
    t.Amount,
    t.Transaction_Date

FROM customers c

INNER JOIN accounts a
ON c.Cus_ID = a.Cus_ID

INNER JOIN transactions t
ON a.Account_ID = t.Account_ID;
/*E. JOIN Payments and Transactions*/
SELECT
    p.Payment_Number,
    p.Payment_Type,
    p.Amount AS Payment_Amount,
    p.Payment_Status,
    t.Transaction_Number,
    t.Transaction_Type

FROM payments p

INNER JOIN transactions t
ON p.Transaction_ID = t.Transaction_ID;