use bank_db;
show tables;
desc customers;
DESCRIBE accounts;
SHOW CREATE TABLE customers;
SHOW CREATE TABLE accounts;
select * from customers;
select * from accounts;
USE bank_db;
ALTER TABLE customers
DROP COLUMN Account_ID;
USE bank_db;
SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'bank_db'
AND TABLE_NAME = 'customers'
AND COLUMN_NAME = 'Branch_ID'
AND REFERENCED_TABLE_NAME IS NOT NULL;
ALTER TABLE customers
DROP FOREIGN KEY fk_branch_ID;

ALTER TABLE customers
DROP COLUMN Account_ID;
ALTER TABLE customers
DROP COLUMN Branch_ID;

delimiter //
create  procedure GetAllCustomers()
begin
select Cus_ID ID, Cus_number Num, F_name F,M_name M, L_name L ,gender G, phone_number Num
 from customers;
end //

DELIMITER //
CREATE PROCEDURE GETCUSTOMER_IDs(
in p_cus_id int,
in p_cus_number varchar(20),
in p_L_name varchar(10),
in p_gender varchar(1),
in p_date_of_birth date,
in P_registration_date date
)
begin
insert into customer(cus_id,cus_number,L_name,gender,date_of_birth,registration_date)
values(1,CUS000021,Johnson,m,1989-04-12,2026-08-27)
from customers;
end delimiter //

call GETCUSTOMER_IDs(1,CUS000021);

SELECT
    c.Cus_ID,
    c.Cus_Number,
    CONCAT(c.F_Name, ' ', c.L_Name) AS Customer_Name,
    c.Email,
    c.Phone_Number,
    a.Account_ID,
    a.Account_Number,
    a.Account_Type,
    a.Currency,
    a.Balance,
    a.Account_Status
FROM customers c
INNER JOIN accounts a
    ON c.Cus_ID = a.Cus_ID
ORDER BY c.Cus_ID;

DESCRIBE transactions;
SELECT * FROM transactions
LIMIT 5;

USE access_bank_db;

/* Create the Deposit Stored Procedure */
DELIMITER //

CREATE PROCEDURE sp_deposit(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2),
    IN p_description VARCHAR(255)
)
BEGIN
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_customer_id INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_not_found INT DEFAULT 0;
    DECLARE v_transaction_number VARCHAR(30);

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Deposit amount must be greater than zero';
    END IF;

    START TRANSACTION;

    SELECT Cus_ID, Balance, Account_Status
    INTO v_customer_id, v_balance, v_status
    FROM accounts
    WHERE Account_ID = p_account_id
    FOR UPDATE;

    IF v_not_found = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    SET v_transaction_number =
        CONCAT('D', LEFT(REPLACE(UUID(), '-', ''), 29));

    UPDATE accounts
    SET Balance = Balance + p_amount
    WHERE Account_ID = p_account_id;

    INSERT INTO transactions (
        transaction_number,
        account_id,
        cus_id,
        transaction_type,
        amount,
        description,
        transaction_status
    )
    VALUES (
        v_transaction_number,
        p_account_id,
        v_customer_id,
        'Deposit',
        p_amount,
        p_description,
        'Completed'
    );

    COMMIT;

    SELECT
        'Deposit Successful' AS Message,
        v_transaction_number AS Transaction_Number,
        p_account_id AS Account_ID,
        p_amount AS Deposited_Amount,
        v_balance + p_amount AS New_Balance;

END //

DELIMITER ;

SELECT
    Account_ID,
    Account_Number,
    Balance,
    Account_Status
FROM accounts
LIMIT 5;
CALL sp_deposit(1, 500.00, 'Initial deposit test');
SELECT
    Account_ID,
    Account_Number,
    Balance
FROM accounts
WHERE Account_ID = 1;
SELECT *
FROM transactions
WHERE transaction_type = 'Deposit'
ORDER BY transaction_id DESC;
/* Withdrawal  System
A withdrawal occurs when a customer takes money out of their bank account.*/

USE bank_db;

DELIMITER //

CREATE PROCEDURE sp_withdraw(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2),
    IN p_description VARCHAR(255)
)
BEGIN
    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_customer_id INT;
    DECLARE v_status VARCHAR(20);
    DECLARE v_not_found INT DEFAULT 0;
    DECLARE v_transaction_number VARCHAR(30);

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_not_found = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate withdrawal amount
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Withdrawal amount must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Retrieve account information and lock the account row
    SELECT Cus_ID, Balance, Account_Status
    INTO v_customer_id, v_balance, v_status
    FROM accounts
    WHERE Account_ID = p_account_id
    FOR UPDATE;

    -- Check account existence
    IF v_not_found = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account does not exist';
    END IF;

    -- Check account status
    IF v_status <> 'Active' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    -- Check sufficient balance
    IF v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    -- Generate withdrawal transaction number
    SET v_transaction_number =
        CONCAT('W', LEFT(REPLACE(UUID(), '-', ''), 29));

    -- Update account balance
    UPDATE accounts
    SET Balance = Balance - p_amount
    WHERE Account_ID = p_account_id;

    -- Record withdrawal transaction
    INSERT INTO transactions (
        transaction_number,
        account_id,
        cus_id,
        transaction_type,
        amount,
        description,
        transaction_status
    )
    VALUES (
        v_transaction_number,
        p_account_id,
        v_customer_id,
        'Withdrawal',
        p_amount,
        p_description,
        'Completed'
    );

    COMMIT;

    -- Display withdrawal confirmation
    SELECT
        'Withdrawal Successful' AS Message,
        v_transaction_number AS Transaction_Number,
        p_account_id AS Account_ID,
        p_amount AS Withdrawn_Amount,
        v_balance - p_amount AS Remaining_Balance;

END //

DELIMITER ;

CALL sp_withdraw(
    1,
    200.00,
    'ATM cash withdrawal test'
);
SELECT
    Account_ID,
    Account_Number,
    Balance
FROM accounts
WHERE Account_ID = 1;
SELECT *
FROM transactions
WHERE transaction_type = 'Withdrawal'
ORDER BY transaction_id DESC;
CALL sp_withdraw(
    1,
    199999999.00,
    'Insufficient balance'
);

/*Fund Transfer Management System
Create the Transfer Stored Procedure*/
USE bank_db;

DELIMITER //

CREATE PROCEDURE sp_transfer(
    IN p_sender_account INT,
    IN p_receiver_account INT,
    IN p_amount DECIMAL(15,2),
    IN p_description VARCHAR(255)
)
BEGIN
    DECLARE v_sender_balance DECIMAL(15,2);
    DECLARE v_receiver_balance DECIMAL(15,2);

    DECLARE v_sender_customer INT;
    DECLARE v_receiver_customer INT;

    DECLARE v_sender_status VARCHAR(20);
    DECLARE v_receiver_status VARCHAR(20);

    DECLARE v_sender_currency VARCHAR(3);
    DECLARE v_receiver_currency VARCHAR(3);

    DECLARE v_not_found INT DEFAULT 0;

    DECLARE v_transfer_reference VARCHAR(30);
    DECLARE v_sender_reference VARCHAR(50);
    DECLARE v_receiver_reference VARCHAR(50);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate transfer amount
    IF p_amount IS NULL OR p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be greater than zero';
    END IF;

    -- Prevent transfer to the same account
    IF p_sender_account = p_receiver_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Sender and receiver accounts cannot be the same';
    END IF;

    START TRANSACTION;

    -- Lock both accounts in a consistent order
    BEGIN
        DECLARE v_done INT DEFAULT 0;
        DECLARE v_account_id INT;

        DECLARE account_cursor CURSOR FOR
            SELECT Account_ID
            FROM accounts
            WHERE Account_ID IN (
                p_sender_account,
                p_receiver_account
            )
            ORDER BY Account_ID
            FOR UPDATE;

        DECLARE CONTINUE HANDLER FOR NOT FOUND
            SET v_done = 1;

        OPEN account_cursor;

        lock_loop: LOOP
            FETCH account_cursor INTO v_account_id;

            IF v_done = 1 THEN
                LEAVE lock_loop;
            END IF;

        END LOOP;

        CLOSE account_cursor;
    END;

    -- Retrieve sender information
    SELECT Cus_ID, Balance, Account_Status, Currency
    INTO v_sender_customer, v_sender_balance,
         v_sender_status, v_sender_currency
    FROM accounts
    WHERE Account_ID = p_sender_account;

    -- Retrieve receiver information
    SELECT Cus_ID, Balance, Account_Status, Currency
    INTO v_receiver_customer, v_receiver_balance,
         v_receiver_status, v_receiver_currency
    FROM accounts
    WHERE Account_ID = p_receiver_account;

    -- Validate account status
    IF v_sender_status <> 'Active'
       OR v_receiver_status <> 'Active' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';

    END IF;

    -- Validate currency
    IF v_sender_currency <> v_receiver_currency THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account currencies must match';
    END IF;

    -- Check sender balance
    IF v_sender_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient sender balance';
    END IF;

    -- Generate transaction references
    SET v_transfer_reference =
        CONCAT('T', LEFT(REPLACE(UUID(), '-', ''), 29));

    SET v_sender_reference =
        CONCAT(v_transfer_reference, 'S');

    SET v_receiver_reference =
        CONCAT(v_transfer_reference, 'R');

    -- Deduct from sender
    UPDATE accounts
    SET Balance = Balance - p_amount
    WHERE Account_ID = p_sender_account;

    -- Credit receiver
    UPDATE accounts
    SET Balance = Balance + p_amount
    WHERE Account_ID = p_receiver_account;

    -- Record sender transaction
    INSERT INTO transactions (
        transaction_number,
        account_id,
        cus_id,
        transaction_type,
        amount,
        description,
        transaction_status,
        reference_number
    )
    VALUES (
        v_sender_reference,
        p_sender_account,
        v_sender_customer,
        'Transfer',
        p_amount,
        CONCAT('Transfer sent: ', p_description),
        'Completed',
        v_transfer_reference
    );

    -- Record receiver transaction
    INSERT INTO transactions (
        transaction_number,
        account_id,
        cus_id,
        transaction_type,
        amount,
        description,
        transaction_status,
        reference_number
    )
    VALUES (
        v_receiver_reference,
        p_receiver_account,
        v_receiver_customer,
        'Transfer',
        p_amount,
        CONCAT('Transfer received: ', p_description),
        'Completed',
        v_transfer_reference
    );

    COMMIT;

    -- Display transfer confirmation
    SELECT
        'Transfer Successful' AS Message,
        v_transfer_reference AS Transfer_Reference,
        p_sender_account AS Sender_Account,
        p_receiver_account AS Receiver_Account,
        p_amount AS Transfer_Amount,
        v_sender_balance - p_amount AS Sender_New_Balance,
        v_receiver_balance + p_amount AS Receiver_New_Balance;

END //

DELIMITER ;

/*Test Your Transfer Procedure*/
SELECT
    Account_ID,
    Account_Number,
    Currency,
    Balance,
    Account_Status
FROM accounts
WHERE Account_Status = 'Active'
ORDER BY Account_ID;

CALL sp_transfer(
    1,
    2,
    500.00,
    'active'
);
/*Verify the Results*/
SELECT
    Account_ID,
    Account_Number,
    Balance
FROM accounts
WHERE Account_ID IN (1, 2);

/*Check the transfer records:*/
SELECT
    transaction_number,
    account_id,
    transaction_type,
    amount,
    description,
    transaction_status,
    reference_number
FROM transactions
WHERE reference_number IS NOT NULL
ORDER BY transaction_id DESC;

DELIMITER //
CREATE PROCEDURE GETCUSTOMER_IDs(
in p_cus_id int,
in p_cus_number varchar(20),
in p_L_name varchar(10),
in p_gender varchar(1),
in p_date_of_birth date,
in P_registration_date date
)
begin
insert into customer(cus_id,cus_number,L_name,gender,date_of_birth,registration_date)
values(1,CUS000021,Johnson,m,1989-04-12,2026-08-27)
from customers;
end delimiter //

call GETCUSTOMER_IDs(1,CUS000021);

call GetAllCustomers

select * from accounts;

ALTER TABLE ACCOUNT
rename TO ACCOUNTS;

select * from Accounts;

drop table accounts;

/* this querie closes a bank account.
it chnages the status to close 
and record the closing date.
*/
use bank_db;

update accounts
set account_status = 'close',
Closing_Date = current_date
where account_number = '1000000002';

update accounts
set account_status = 'close',
Closing_Date = current_date
where account_number = '10000000018';
/* to join two relations */
SELECT
    (Accounts.Account_id, customers.cus_id, Balance,Account_Status,Opening_Date,Closing_Date)
FROM Accounts
join customers on Accounts.cus_id = Accounts.Account_id;
/* update table */
update accounts 
set currency = USD
where acoount_id = 18;

select * from accounts;

alter table accounts
add column Account_Type varchar(10);

 /* another way of inserting multiple but its not seems to be working  */ 
 
 update accounts
 set account_id = case account_type
 when 2 then 'saving'
 when 3 then 'current'
 when 4 then 'savings'
 when 5 then 'savings'
 when 6 then 'savings'
 end
 where account_id(2,3,4,5,6);
 
 /* update table */
 update accounts 
 set account_type = 'savings'
 where account_id = 5;
 
select customers.cus_id,F_name,M_name,L_name,accounts.account_number,accounts.balance
from customers 
join accounts on customers.account_id = account_id;

use bank_db;

select customers.cus_id,F_name,M_name,L_name,account_number,balance
from customers 
inner join accounts on customers.account_id = accounts.account_id
;

select * from customers;

drop table customers;
alter table customers drop column Doct_Type;
select * from customers;
alter table customers 
modify UpdatedAt timestamp DEFAULT current_timestamp on update current_timestamp;
/* outout of two or relations */ 
SELECT
    employees.employee_id,
    employees.f_name,
    employees.m_name,
    employees.l_name,
    employees.position,
    employees.salary,
    departments.department_name,
    branch.branch_name
FROM employees
INNER JOIN departments
    ON employees.department_id = departments.department_id
INNER JOIN branch
    ON employees.branch_id = branch.branch_id
    ;

/* output of three table with a branch_code */

SELECT
    employees.employee_id,
    employees.f_name,
    employees.m_name,
    employees.l_name,
    employees.position,
    employees.salary,
    departments.department_name,
    branch.branch_name
FROM employees
INNER JOIN departments
    ON employees.department_id = departments.department_id
INNER JOIN branch
    ON employees.branch_id = branch.branch_id
    WHERE branch.branch_code = 'BR001';
    
    /* join two table */
SELECT
    customers.Cus_ID,
    F_Name,
    L_Name,
    Account_Number,
    Account_Type
FROM customers
INNER JOIN accounts
    ON customers.account_id = accounts.account_id;
    
    select * from departments 
    
    update departments 
    set employee_id = 3
    where department_id = 18;
    
    /* CREATE PROCEDURE WITH A PARAMETER */
DELIMITER //
   CREATE PROCEDURE GET_EMPLOYEES_BY_BRANCH_ID (IN P_BRANCH_ID VARCHAR(20)
   )
BEGIN 

SELECT
    employees.employee_id,
    employees.f_name,
    employees.m_name,
    employees.l_name,
    employees.position,
    employees.salary,
    departments.department_name,
    branch.branch_name
FROM employees
INNER JOIN departments
    ON employees.department_id = departments.department_id
INNER JOIN branch
    ON employees.branch_id = branch.branch_id
    WHERE branch.branch_code = P_BRANCH_ID;
END //
DELIMITER ;
