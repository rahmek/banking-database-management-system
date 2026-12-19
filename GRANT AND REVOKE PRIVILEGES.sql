/*3. SCRIPT TWO: GRANT AND REVOKE PRIVILEGES 
This is one of the most important responsibilities of a DBA.
GRANT gives a user permission to perform specific database operations.
REVOKE removes previously assigned permissions.
*/
/*Grant a select permission */
GRANT SELECT
ON bank_db.customers
TO 'bank_employee'@'localhost';
/*Grant insert permission */
GRANT INSERT
ON bank_db.customers
TO 'bank_employee'@'localhost';
/*Grant update permission*/
GRANT UPDATE
ON bank_db.customers
TO 'bank_employee'@'localhost';
/*Grant multiple permissions*/
GRANT SELECT, INSERT, UPDATE
ON bank_db.customers
TO 'bank_employee'@'localhost';
/*Revoke permission*/
REVOKE UPDATE
ON bank_db.customers
FROM 'bank_employee'@'localhost';
/*privilleges view*/
SHOW GRANTS FOR 'bank_employee'@'localhost';