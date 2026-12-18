/*SCRIPT 1: BEFORE INSERT TRIGGER
Purpose: Validate transaction amounts before inserting them.

I don't want a bank transaction with a zero or negative amount. */
DELIMITER //

CREATE TRIGGER before_transaction_insert
BEFORE INSERT ON transactions
FOR EACH ROW

BEGIN

    IF NEW.Amount <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transaction amount must be greater than zero';

    END IF;

END //

DELIMITER ;
/*SCRIPT 2: AFTER INSERT TRIGGER
Purpose: Automatically update an account balance after a successful transaction.*/
DELIMITER //

CREATE TRIGGER after_transaction_insert
AFTER INSERT ON transactions
FOR EACH ROW

BEGIN

    IF NEW.Transaction_Type = 'Deposit' THEN

        UPDATE accounts
        SET Balance = Balance + NEW.Amount
        WHERE Account_ID = NEW.Account_ID;

    ELSEIF NEW.Transaction_Type = 'Withdrawal' THEN

        UPDATE accounts
        SET Balance = Balance - NEW.Amount
        WHERE Account_ID = NEW.Account_ID;

    END IF;

END //

DELIMITER ;

/*SCRIPT 3: BEFORE UPDATE TRIGGER
Purpose: Prevent an account balance from becoming negative.

A bank should not allow an account balance to fall below zero unless an approved overdraft facility exists.*/
DELIMITER //

CREATE TRIGGER before_account_update
BEFORE UPDATE ON accounts
FOR EACH ROW

BEGIN

    IF NEW.Balance < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance. Negative balance is not allowed';

    END IF;

END //

DELIMITER ;
/*SCRIPT 4: AFTER DELETE TRIGGER
Purpose: Maintain an audit record when a customer record is deleted.*/
CREATE TABLE customer_delete_audit (

    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,

    Cus_ID INT,

    Customer_Name VARCHAR(100),

    Deleted_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

DELIMITER //

CREATE TRIGGER after_customer_delete
AFTER DELETE ON customers
FOR EACH ROW

BEGIN

    INSERT INTO customer_delete_audit
    (
        Cus_ID,
        Customer_Name
    )

    VALUES
    (
        OLD.Cus_ID,
        CONCAT(OLD.F_Name, ' ', OLD.L_Name)
    );

END //

DELIMITER ;
/*to view a trigger*/
SHOW TRIGGERS;
/*To inspect a particular trigger*/
SHOW CREATE TRIGGER before_transaction_insert;
/*to delete a trigger*/
DROP TRIGGER IF EXISTS before_transaction_insert;