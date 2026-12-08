-- Employee Reporting
-- Database: PostgreSQL
-- Dataset: HR Employees
-- Purpose: Practical HR reporting and data transformation


-- 01. Annual Salary Report
-- Retrieve the top 5 highest-paid employees.

SELECT first_name,
       last_name,
       salary AS monthly_salary,
       salary * 12 AS annual_salary
FROM hr.employees
WHERE salary IS NOT NULL
ORDER BY annual_salary DESC
LIMIT 5;


-- 02. Corporate Email Generation
-- Generate standardized corporate email addresses.

SELECT first_name,
       last_name,
       email AS old_email,
       REPLACE(
           LOWER(CONCAT(last_name, '.', first_name, '@company.com')),
           ' ', ''
       ) AS new_email
FROM hr.employees;


-- 03. Salary Classification Report
-- Classify employees based on their monthly salaries.

SELECT first_name,
       last_name,
       salary,
       CASE
           WHEN salary IS NULL OR salary = 0 THEN 'Needs Update'
           WHEN salary >= 15000 THEN 'Executive'
           WHEN salary >= 10000 THEN 'High'
           WHEN salary >= 5000 THEN 'Medium'
           ELSE 'Entry Level'
       END AS salary_level
FROM hr.employees
ORDER BY salary DESC NULLS LAST;


-- 04. Comprehensive Employee Profile Report
-- Combine data transformation, conditional expressions,
-- NULL handling, filtering, and salary calculations.

SELECT employee_id,
       UPPER(CONCAT(first_name, ' ', last_name)) AS full_name,
       LOWER(email) AS email,
       COALESCE(phone_number, email) AS contact_info,
       CASE
           WHEN hire_date < '1997-01-01' THEN 'Experienced'
           ELSE 'New'
       END AS experience_level,
       NULLIF(salary, 0) * 12 AS annual_salary
FROM hr.employees
WHERE department_id IN (3, 5, 8)
ORDER BY annual_salary DESC NULLS LAST;
