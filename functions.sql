 /* functions 
    A function is useful when you want to calculate or return one value. 
    Unlike a procedure, you can use a function directly inside a SELECT statement.    
    */
    DELIMITER //

CREATE FUNCTION Calculate_Balance(
    current_balance DECIMAL(15,2),
    deposit_amount DECIMAL(15,2)
)
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    RETURN current_balance + deposit_amount;
END //

DELIMITER ;

/* call the function */

    SELECT Calculate_Balance(5000.00, 1500.00) AS New_Balance;
    
    DELIMITER //

CREATE FUNCTION Calculate_Withdrawal(
    current_balance DECIMAL(15,2),
    withdrawal_amount DECIMAL(15,2)
)
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    RETURN current_balance - withdrawal_amount;
END //

DELIMITER ;

SELECT Calculate_Withdrawal(5000.00, 1200.00) AS Remaining_Balance;

DELIMITER //

CREATE FUNCTION Calculate_Interest(
    principal DECIMAL(15,2),
    interest_rate DECIMAL(5,2)
)
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    RETURN principal * (interest_rate / 100);
END //

DELIMITER ;

SELECT Calculate_Interest(10000.00, 5.00) AS Interest;

DELIMITER //

CREATE FUNCTION Balance_With_Interest(
    principal DECIMAL(15,2),
    interest_rate DECIMAL(5,2)
)
RETURNS DECIMAL(15,2)
DETERMINISTIC
BEGIN
    RETURN principal + (principal * interest_rate / 100);
END //

DELIMITER ;

SELECT Balance_With_Interest(10000.00, 5.00) AS Final_Balance;

DELIMITER //

CREATE FUNCTION Customer_Full_Name(
    first_name VARCHAR(20),
    middle_name VARCHAR(20),
    last_name VARCHAR(20)
)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    RETURN CONCAT_WS(' ', first_name, middle_name, last_name);
END //

DELIMITER ;

SELECT Customer_Full_Name(
    'Abdulai',
    'Momoh',
    'Kargbo'
) AS Full_Name;
/* You can also use the function on every customer*/
SELECT
    Cus_ID,
    Customer_Full_Name(F_Name, M_Name, L_Name) AS Full_Name,
    Phone_Number,
    Email
FROM customers;

/* Function to determine account status

For example, if balance is greater than zero, return Active; otherwise return Inactive.*/

DELIMITER //

CREATE FUNCTION Check_Account_Status(
    account_balance DECIMAL(15,2)
)
RETURNS VARCHAR(20)
DETERMINISTIC
BEGIN
    IF account_balance > 0 THEN
        RETURN 'Active';
    ELSE
        RETURN 'Inactive';
    END IF;
END //

DELIMITER ;
use bank_db;
SELECT
    Account_Number,
    Balance,
    Check_Account_Status(Balance) AS Status
FROM accounts;

/*If you have Date_of_birth in your customer table*/

DELIMITER //

CREATE FUNCTION Calculate_Age(
    date_of_birth DATE
)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE());
END //

DELIMITER ;

SELECT
    Cus_ID,
    F_Name,
    L_Name,
    Date_of_birth,
    Calculate_Age(Date_of_birth) AS Age
FROM customers;

/*to see function*/
SHOW FUNCTION STATUS
WHERE Db = DATABASE();

/*to delete function*/
DROP FUNCTION Calculate_Balance;