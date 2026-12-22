/*PERFORMANCE OPTIMIZATION 
Database performance optimization is the process of improving 
how quickly and efficiently a database retrieves, stores, and processes information.*/
SHOW INDEX FROM customers;
SHOW INDEX FROM accounts;
/*create an index*/
CREATE INDEX idx_customer_email
ON customers (Email);
SHOW INDEX FROM customers;
/*remove an index*/
DROP INDEX idx_customer_email
ON customers;

SHOW INDEX FROM customers;
SHOW INDEX FROM accounts;
SHOW INDEX FROM transactions;
SHOW INDEX FROM payments;
SHOW INDEX FROM loans;
SHOW INDEX FROM employees;
SHOW INDEX FROM branches;

CREATE INDEX idx_transactions_date
ON transactions (transaction_date);
SELECT *
FROM transactions
WHERE transaction_date = '2026-01-05';
-- Create a composite index
CREATE INDEX idx_transactions_account_date
ON transactions (account_id, transaction_date);
SELECT *
FROM transactions
WHERE account_id = 101
AND transaction_date >= '2026-01-01';
SHOW INDEX FROM transactions;
-- Create a UNIQUE index
CREATE UNIQUE INDEX idx_unique_transaction_number
ON transactions(transaction_number);
-- Use EXPLAIN to analyse index usage
EXPLAIN
SELECT *
FROM transactions
WHERE account_id = 101;

/*2. Query optimization means writing SQL queries in a way that reduces unnecessary database work.*/
SELECT *
FROM customers;

SELECT F_Name, L_Name, Email
FROM customers;
/*3. Execution Plan Analysis
MySQL provides EXPLAIN to show how it plans to execute a query.*/

EXPLAIN
SELECT *
FROM customers
WHERE Email = 'abdul.bangura23@gmail.com';
-- delete index 
DROP INDEX idx_account_id
ON transactions;

/* 4. Database Maintenance
You can use the following commands to inspect and maintain your database.*/

SHOW TABLE STATUS;
ANALYZE TABLE customers;
CHECK TABLE customers;

SHOW INDEX FROM customers;

SHOW INDEX FROM accounts;
USE bank_db;

-- Check indexes in customers
SHOW INDEX FROM customers;

-- Check indexes in accounts
SHOW INDEX FROM accounts;

-- Check indexes in transactions
SHOW INDEX FROM transactions;

-- Check indexes in payments
SHOW INDEX FROM payments;

-- Check indexes in loans
SHOW INDEX FROM loans;

DESCRIBE transactions;