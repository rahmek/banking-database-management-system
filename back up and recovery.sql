-- BACKUP_AND_RECOVERY

/*| File | Purpose |
|---|---|
| `full_backup.md` | Documents how to perform a complete database backup. |
| `database_restore.md` | Explains how to restore a database from a backup file. |
| `mysqldump_commands.md` | Contains practical MySQL backup and export commands. |
| `recovery_testing.md` | Documents backup restoration tests and recovery results. |*/
/* full_backup.md
This document explains how to back up your entire bank_db database.
Open Windows CMD and execute:
-- mysqldump -u root -p --databases bank_db > bank_db_backup.sql
*/
/* Explanation:
- mysqldump: MySQL backup utility.
- -u root: Specifies the MySQL username.
- -p: Requests your password.
- --databases bank_db: Specifies the database.
- >: Redirects the output into a backup file.*/

/* database_restore.md

This document explains how to recover your database.
Open Windows CMD and execute:

mysql -u root -p < bank_db_backup.sql 
*/
/* mysqldump_commands.md
This document will contain commonly used DBA backup commands*/
-- mysqldump -u root -p bank_db > full_backup.sql
-- back up specific tables 
-- mysqldump -u root -p bank_db customers accounts transactions > banking_tables.sql
-- back up database structure only 
-- mysqldump -u root -p --no-data bank_db > database_structure.sql
-- recovery test
-- CREATE DATABASE bank_db_test;