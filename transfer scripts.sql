USE access_bank_db;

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
/*Test Transfer Procedure*/
SELECT
    Account_ID,
    Account_Number,
    Currency,
    Balance,
    Account_Status
FROM accounts
WHERE Account_Status = 'Active'
ORDER BY Account_ID;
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
