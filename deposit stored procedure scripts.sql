USE bank_db;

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
