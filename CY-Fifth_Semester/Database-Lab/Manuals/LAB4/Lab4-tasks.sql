-- 1. ARITHMETIC OPERATORS 

select first_name, last_name, salary, salary*12 as annual_salary, salary+500 as salary_with_bonus
from EMPLOYEES;

--2. LOGICAL OPERATORS  AND / OR 

SELECT employee_id, first_name, last_name, department_id, salary
FROM employees
WHERE (department_id = 50 AND salary > 5000)
   OR department_id = 80;
   
-- 3

SELECT employee_id, first_name, last_name, job_id, commission_pct
FROM employees
WHERE job_id <> 'SA_REP'
  AND commission_pct IS NOT NULL;
  
-- 4.

SELECT first_name, salary, hire_date
FROM employees
WHERE salary BETWEEN 4000 AND 9000
ORDER BY salary DESC;

-- 5

SELECT employee_id, first_name, last_name
FROM employees
WHERE last_name LIKE 'S%a_';

-- 6
SELECT DISTINCT job_id
FROM employees
WHERE department_id IN (20, 50, 100);

-- 8

SELECT e.employee_id AS "ID",
       e.first_name || ' ' || e.last_name AS "Full Name",
       e.salary AS "Monthly Pay"
FROM employees e
ORDER BY "Monthly Pay" DESC;

-- 9

SELECT employee_id,
       first_name,
       hire_date,
       (SYSDATE - hire_date) AS days_worked,
       EXTRACT(YEAR FROM hire_date) AS hire_year,
       ADD_MONTHS(hire_date, 6) AS hire_date_plus_6_months
FROM employees;