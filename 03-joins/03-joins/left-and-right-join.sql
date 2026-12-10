-- LEFT JOIN and RIGHT JOIN Practice
-- Database: PostgreSQL
-- Dataset: HR Employees and Departments


-- 01. Retrieve all employees and their department names

SELECT e.employee_id,
       e.first_name,
       e.last_name,
       d.department_name
FROM hr.employees AS e
LEFT JOIN hr.departments AS d
    ON e.department_id = d.department_id;


-- 02. Identify employees without a matching department

SELECT e.employee_id,
       e.first_name,
       e.last_name
FROM hr.employees AS e
LEFT JOIN hr.departments AS d
    ON e.department_id = d.department_id
WHERE d.department_id IS NULL;


-- 03. Retrieve all departments, including empty departments

SELECT d.department_name,
       e.first_name,
       e.last_name
FROM hr.employees AS e
RIGHT JOIN hr.departments AS d
    ON e.department_id = d.department_id;


-- 04. Count employees in each department
-- Include departments with zero employees.

SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM hr.departments AS d
LEFT JOIN hr.employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;


-- 05. Department salary report
-- Replace missing salary totals with zero.

SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM hr.departments AS d
LEFT JOIN hr.employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary DESC;
