#  DATABASE ADMINISTRATION PORTFOLIO

 ## ABDULAI MOMOH KARGBO

Welcome to my Oracle Database Administration (DBA) Portfolio. This repository showcases my practical knowledge and skills in SQL, PL/SQL, database design, administration, security, performance optimization, and database management.

### 1. DATABASE DESIGN AND ARCHITECTURE

The Banking Database Management System (bank_db) is designed using a relational database model implemented in MySQL 8.0. The database organises and manages essential banking information, including customers, accounts,transactions, payments, loans, employees, branches, and departments. Its design establishes structured relationships between tables through primary keys and foreign keys to ensure data integrity, consistency, accuracy, and efficient data retrieval. The system also incorporates relational constraints and database security principles to support reliable data management, minimise data redundancy, and maintain referential integrity. Overall, the database architecture provides a structured and scalable foundation for banking operations, reporting, and administrative management.

| TABLE NAME | VIEW |
|---|---|
| DATABASE ARCHITECTURE | [View Database Architecture](ce396aee-8646-4e8b-a749-ad3654429569.png) |
| ER DIAGRAM | [View Entity Relationship Diagram](2f4fd72e-058a-4296-9f6c-4189f6402d44%20ERD.png) |

## 2. DATABASE CREATION 

This section demonstrates the creation and management of the banking database, including the development of tables, columns, data types, primary keys, foreign keys, constraints, and relationships.

| TABLE NAME | VIEW SQL SCRIPT |
|---|---|
| CUSTOMERS | [View Customers Script](customers%20scripts%20code.sql) |
| ACCOUNTS | [View Accounts Script](scripts%20for%20accounts.sql) |
| EMPLOYEES | [View Employees Script](scripts%20for%20employyes%20data.sql) |
| PAYMENTS | [View Payments Script](payments_scripts.sql) |
| DEPARTMENTS | [View Departments Script](script%20department%20data.sql) |
| BRANCHES | [View Branches Script](scripts%20for%20branch_data.sql) |
| TRANSACTIONS | [View Transactions Script](scripts%20for%20branch_data.sql) |
| LOANS | [View Loans Script](loans_scripts%20code.sql) |

### 2. SQL QUERIES

This section demonstrates fundamental SQL operations used to retrieve, filter, sort, and analyze banking records. It includes SELECT statements, WHERE conditions, ORDER BY, DISTINCT, and aggregate functions.

| CATEGORY | VIEW SCRIPT |
|---|---|
| BASIC SQL QUERIES | [View Basic Queries](Basic%20Sql%20queries.%20sql.sql) |
| JOINs AND RELATIONSHIPS | [View JOINs and Relationships](Join%20and%20ralationship.sql) |
| SUBQUERIES | [View Subqueries](SubQueries.sql) |
| DATA MANIPULATION (DML) | [View Data Manipulation](DATA%20MANIPULATION.sql) |

### 3.  PL/SQL DEVELOPMENT

This section demonstrates database programming techniques used to automate operations and manage business logic within the database. It includes stored procedures, functions, views, and triggers.

| CATEGORY | VIEW SQL SCRIPT |
|---|---|
| STORED PROCEDURES | [View Stored Procedures](stored%20procudures.sql) |
| FUNCTIONS | [View Functions](functions.sql) |
| VIEWS | [View Views Script](views%20script.sql) |
| TRIGGERS | [View Triggers Script](trigger%20scripts.sql) |

### 4. DATABASE SECURITY AND ACCESS CONTROL

This section demonstrates database security practices designed to protect sensitive banking information. It covers user management, role-based access control, privilege assignment, and GRANT and REVOKE operations.

| CATEGORY | VIEW SQL SCRIPT |
|---|---|
| USER MANAGEMENT | [View User Management](USER%20MANAGEMENT.sql) |
| GRANT AND REVOKE PRIVILEGES | [View Grant and Revoke](GRANT%20AND%20REVOKE%20PRIVILEGES.sql) |
| ACCESS CONTROL | [View Access Control](https://github.com/rahmek/banking-database-management-system/commit/92be543db17921fa07ddebbc9a0c175829fc33fc) |
| DATA MANIPULATION | [View Data Manipulation](DATA%20MANIPULATION.sql) |


##  PERFORMANCE OPTIMIZATION

This section demonstrates database performance management techniques designed to improve query execution, database efficiency, and data retrieval.

| CATEGORY | SQL SCRIPT |
|---|---|
| PERFORMANCE OPTIMIZATION | [View Performance Optimization Script](PERFORMANCE%20OPTIMIZATION.sql) |


##  BACKUP AND RECOVERY

This section demonstrates database backup and recovery practices designed to protect banking data and support database restoration in the event of data loss or system failure.

| CATEGORY | SQL SCRIPT |
|---|---|
| BACKUP AND RECOVERY | [View Backup and Recovery Script](back%20up%20and%20recovery.sql) |

### 7. Project Documentation
- [Database Overview](Database-Design/README.md)
- [Entity Relationship Diagram](Database-Design/ERD.md)
- [Project Screenshots](Screenshots/README.md)

---

**Technologies:** Oracle SQL | PL/SQL | MySQL | SQL Server | GitHub

**Professional Focus:** Database Administration | Database Security | Data Management | Performance Optimization


BANKING-DATABASE-MANAGEMENT-SYSTEM/
│
├── README.md
│
├── 01_DATABASE_DESIGN/
│   ├── database_architecture.png
│   ├── ERD_diagram.png
│   ├── database_schema.sql
│   └── data_dictionary.md
│
├── 02_DATABASE_CREATION/
│   ├── create_database.sql
│   ├── customers.sql
│   ├── accounts.sql
│   ├── employees.sql 
│   ├── branches.sql
│   ├── departments.sql
│   ├── transactions.sql
│   ├── payments.sql
│   └── loans.sql
│
├── 03_BASIC_SQL/
│   ├── SELECT.sql
│   ├── WHERE.sql
│   ├── ORDER_BY.sql
│   └── aggregate_functions.sql
│
├── 04_ADVANCED_SQL/
│   ├── joins.sql
│   ├── subqueries.sql
│   ├── data_manipulation.sql
│   └── relationships.sql
│
├── 05_DATABASE_PROGRAMMING/
│   ├── stored_procedures.sql
│   ├── functions.sql
│   ├── views.sql
│   └── triggers.sql
│
├── 06_DATABASE_SECURITY/
│   ├── user_management.sql
│   ├── roles.sql
│   ├── grant_privileges.sql
│   ├── revoke_privileges.sql
│   └── access_control.sql
│
├── 07_PERFORMANCE_OPTIMIZATION/
│   ├── index_management.sql
│   ├── query_optimization.sql
│   ├── execution_plans.sql
│   └── performance_testing.md
│
├── 08_BACKUP_AND_RECOVERY/
│   ├── full_backup.md
│   ├── database_restore.md
│   ├── mysqldump_commands.md
│   └── recovery_testing.md
│
├── 09_DATABASE_MONITORING/
│   ├── database_health_checks.sql
│   ├── process_monitoring.sql
│   ├── connection_monitoring.sql
│   └── monitoring_documentation.md
│
├── 10_DATABASE_ADMINISTRATION/
│   ├── database_users.sql
│   ├── database_maintenance.sql
│   ├── tablespace_and_storage.md
│   └── server_configuration.md
│
├── 11_HIGH_AVAILABILITY_AND_DISASTER_RECOVERY/
│   ├── replication_setup.md
│   ├── disaster_recovery_plan.md
│   └── recovery_procedures.md
│
├── 12_AUTOMATION/
│   ├── automated_backup.sh
│   ├── backup_scheduler.md
│   └── maintenance_automation.md
│
├── 13_TESTING_AND_DOCUMENTATION/
│   ├── test_cases.md
│   ├── test_results/
│   ├── screenshots/
│   └── technical_documentation.md
│
└── 14_PROJECT_REPORT/
    ├── project_overview.md
    ├── challenges_and_solutions.md
    └── lessons_learned.md
