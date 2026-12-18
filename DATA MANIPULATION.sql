/*DATA MANIPULATION (DML)
DML stands for Data Manipulation Language.

It allows database administrators to insert, modify and delete records.*/

/* INSERT – Add a new record*/
INSERT INTO transactions
(
    Transaction_Number,
    Account_ID,
    Cus_ID,
    Transaction_Type,
    Amount,
    Description,
    Transaction_Status
)

VALUES
(
    'TXN000100',
    1,
    1,
    'Deposit',
    5000.00,
    'Initial cash deposit',
    'Completed'
);
/*UPDATE – Modify existing records
Update a customer's status.*/

UPDATE customers

SET Customer_Status = 'Inactive'

WHERE Cus_ID = 1;
/*Update an account balance:*/
UPDATE accounts

SET Balance = Balance + 1000.00

WHERE Account_ID = 1;

/*DELETE – Remove records
Delete a specific transaction.*/
DELETE FROM transactions

WHERE Transaction_Number = 'TXN000100';

START TRANSACTION;

DELETE FROM transactions
WHERE Transaction_Number = 'TXN000100';

ROLLBACK;

/*note: Always use a WHERE condition when deleting records. Without it, you could delete every record in the table.*/