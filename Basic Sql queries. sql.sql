SELECT * FROM customers;

SELECT * FROM accounts;

SELECT * FROM employees;

SELECT * FROM transactions;

-- Find a specific customer
SELECT *
FROM customers
WHERE cus_id = 1;

-- Find employees in a particular department
SELECT *
FROM employees
WHERE department_id = 1;

-- Find accounts with a balance greater than 5000
SELECT *
FROM accounts
WHERE balance > 5000;

-- Display customers alphabetically
SELECT *
FROM customers
ORDER BY first_name ASC;

-- Display accounts from highest to lowest balance
SELECT *
FROM accounts
ORDER BY balance DESC;

SELECT DISTINCT account_type
FROM accounts;

SELECT DISTINCT department_id
FROM employees;

-- Display the first five customers
SELECT *
FROM customers
LIMIT 5;

-- Display the first ten transactions
SELECT *
FROM transactions
LIMIT 10;

-- Find customers whose names start with A
SELECT *
FROM customers
WHERE first_name LIKE 'A%';

-- Find customers whose names end with A
SELECT *
FROM customers
WHERE first_name LIKE '%A';

-- Count total customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- Calculate total account balance
SELECT SUM(balance) AS total_balance
FROM accounts;

-- Calculate average account balance
SELECT AVG(balance) AS average_balance
FROM accounts;

-- Find highest account balance
SELECT MAX(balance) AS highest_balance
FROM accounts;

-- Find lowest account balance
SELECT MIN(balance) AS lowest_balance
FROM accounts;