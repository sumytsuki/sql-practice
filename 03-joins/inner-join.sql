-- INNER JOIN Practice
-- Database: PostgreSQL
-- Purpose: Combining related tables using matching records


-- 01. Retrieve employees and their department names

SELECT e.employee_id,
       e.first_name,
       e.last_name,
       d.department_name
FROM hr.employees AS e
INNER JOIN hr.departments AS d
    ON e.department_id = d.department_id;


-- 02. Filter employees by salary after joining tables

SELECT e.first_name,
       e.last_name,
       d.department_name,
       e.salary
FROM hr.employees AS e
INNER JOIN hr.departments AS d
    ON e.department_id = d.department_id
WHERE e.salary > 5000
ORDER BY e.salary DESC;


-- 03. Count employees by department

SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM hr.employees AS e
INNER JOIN hr.departments AS d
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;


-- 04. Department salary analysis

SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count,
       SUM(e.salary) AS total_salary,
       ROUND(AVG(e.salary), 2) AS avg_salary
FROM hr.employees AS e
INNER JOIN hr.departments AS d
    ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 3
ORDER BY total_salary DESC;
