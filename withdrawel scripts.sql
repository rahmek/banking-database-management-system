USE access_bank_db;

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
