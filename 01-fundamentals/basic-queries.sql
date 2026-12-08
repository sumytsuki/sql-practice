-- SQL Fundamentals
-- Database: PostgreSQL
-- Dataset: HR Employees

-- 01. Basic employee selection
SELECT employee_id,
       first_name,
       last_name,
       salary
FROM hr.employees;


-- 02. Filtering with multiple conditions
SELECT first_name,
       last_name,
       salary,
       phone_number
FROM hr.employees
WHERE salary > 6000
  AND phone_number IS NOT NULL;


-- 03. Filtering with IN and BETWEEN
SELECT first_name,
       last_name,
       department_id,
       salary
FROM hr.employees
WHERE department_id IN (3, 5, 8)
  AND salary BETWEEN 5000 AND 10000;


-- 04. Case-insensitive pattern matching
SELECT first_name,
       last_name,
       email
FROM hr.employees
WHERE first_name ILIKE 'A%'
  AND last_name ILIKE '%n';


-- 05. String manipulation
SELECT employee_id,
       UPPER(CONCAT(first_name, ' ', last_name)) AS full_name,
       LOWER(email) AS email
FROM hr.employees;


-- 06. Phone number formatting
SELECT first_name,
       last_name,
       phone_number,
       REPLACE(phone_number, '.', '') AS clean_phone,
       SPLIT_PART(phone_number, '.', 1) AS area_code
FROM hr.employees
WHERE phone_number IS NOT NULL;


-- 07. Handling missing contact information
SELECT first_name,
       last_name,
       COALESCE(
           phone_number,
           phone_number_2,
           email,
           'No contact information'
       ) AS contact_info
FROM hr.employees;


-- 08. Converting invalid salary values to NULL
SELECT first_name,
       last_name,
       salary,
       NULLIF(salary, 0) AS valid_salary
FROM hr.employees;
