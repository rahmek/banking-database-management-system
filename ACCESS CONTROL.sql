/* 4. SCRIPT FOUR: ACCESS CONTROL
Access control ensures that users can only perform authorized operations.*/
/*read oly user*/
CREATE USER 'bank_auditor'@'localhost'
IDENTIFIED BY 'AuditorPassword@2026';

GRANT SELECT
ON bank_db.*
TO 'bank_auditor'@'localhost';
/*transctions officer*/
CREATE USER 'transaction_officer'@'localhost'
IDENTIFIED BY 'TransactionPassword@2026';

GRANT SELECT, INSERT
ON bank_db.transactions
TO 'transaction_officer'@'localhost';
/*assign permission*/
SHOW GRANTS FOR 'bank_auditor'@'localhost';
SHOW GRANTS FOR 'transaction_officer'@'localhost';