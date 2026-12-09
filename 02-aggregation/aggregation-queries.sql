-- SQL Aggregation
-- Database: PostgreSQL
-- Dataset: HR Employees


-- 01. Employee count and salary statistics

SELECT COUNT(employee_id) AS employee_count,
       SUM(salary) AS total_salary,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary,
       ROUND(AVG(salary), 2) AS avg_salary
FROM hr.employees;


-- 02. Retrieve unique department IDs

SELECT DISTINCT department_id
FROM hr.employees
WHERE department_id IS NOT NULL
ORDER BY department_id;


-- 03. Count unique departments and managers

SELECT COUNT(DISTINCT department_id) AS department_count,
       COUNT(DISTINCT manager_id) AS manager_count
FROM hr.employees;


-- 04. Employee count by department

SELECT department_id,
       COUNT(employee_id) AS employee_count
FROM hr.employees
GROUP BY department_id
ORDER BY employee_count DESC;


-- 05. Employee count by department and manager

SELECT department_id,
       manager_id,
       COUNT(employee_id) AS employee_count
FROM hr.employees
GROUP BY department_id, manager_id
ORDER BY department_id, manager_id;


-- 06. Departments with more than 3 employees

SELECT department_id,
       COUNT(employee_id) AS employee_count
FROM hr.employees
GROUP BY department_id
HAVING COUNT(employee_id) > 3
ORDER BY employee_count DESC;


-- 07. Department salary analysis with filtering

SELECT department_id,
       ROUND(AVG(salary), 2) AS avg_salary
FROM hr.employees
WHERE salary > 6000
GROUP BY department_id
HAVING AVG(salary) > 7000
ORDER BY avg_salary DESC;
