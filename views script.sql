/* TO CREATE VIEWS */
CREATE VIEW employee_department_view AS 
SELECT 
    employees.employee_id,
    employees.f_name,
    employees.m_name,
    employees.l_name,
    employees.position,
    employees.salary,
    departments.department_name,
    branch.branch_name
FROM employees
INNER JOIN departments
    ON employees.department_id = departments.department_id
INNER JOIN branch
    ON employees.branch_id = branch.branch_id;
 
/* CALL THE VIEW */
SELECT * 
FROM employee_department_view;

/* CALL THE VIEW */

CREATE VIEW BR001_employees_view AS
SELECT
    e.employee_id,
    e.f_name,
    e.m_name,
    e.l_name,
    e.position,
    e.salary,
    d.department_name,
    b.branch_code,
    b.branch_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department_id = d.department_id
INNER JOIN branch AS b
    ON e.branch_id = b.branch_id
WHERE b.branch_code = 'BR001';

/* CALL THE VIEW */
select *
from br001_employees_view ;

/* call the view */
CREATE VIEW customer_account_branch_view AS
SELECT
    c.Cus_ID,
    c.Cus_Number,
    c.F_Name,
    c.M_Name,
    c.L_Name,
    a.Account_Number,
    a.Account_Type,
    a.Balance,
    a.Account_Status,
    b.Branch_Code,
    b.Branch_Name
FROM customers AS c
INNER JOIN accounts AS a
    ON c.Cus_ID = a.Cus_ID
INNER JOIN branch AS b
    ON a.Branch_ID = b.Branch_ID;
    
    select * 
    from customer_account_branch_view;
    