/*What is Database Security?
Database security refers to the techniques and procedures used to protect a database against unauthorized access, 
modification, deletion and data breaches.

1. Create and manage database users.
2. Assign database privileges.
3. Create and manage user roles.
4. Grant and revoke permissions.
5. Restrict unauthorized database access.*/

/*2. SCRIPT ONE: USER MANAGEMENT
User management involves creating, modifying and deleting database user accounts.*/
/*Create a database users*/

CREATE USER 'bank_employee'@'localhost'
IDENTIFIED BY 'StrongPassword@2026';

CREATE USER 'bank_manager'@'localhost'
IDENTIFIED BY 'ManagerPassword@2026';

/*view database users*/
SELECT User, Host
FROM mysql.user;

/*change a user's password*/
ALTER USER 'bank_employee'@'localhost'
IDENTIFIED BY 'NewStrongPassword@2026';
/*dalete a database user*/
DROP USER 'bank_employee'@'localhost';



