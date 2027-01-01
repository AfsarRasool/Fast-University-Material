-- creating duplicate Tables

CREATE TABLE emp_copy AS
SELECT * FROM employees;

CREATE TABLE dept_copy AS
SELECT * FROM departments;

select * from EMP_COPY;

--Task 1: Basic aggregate functions
--Write one query on employees that shows the total number of employees, the average salary, the
--minimum salary, the maximum salary, and the total salary payout. Give each column a
--meaningful alias.

select count(*)as Total_Employees, avg(salary) as Avg_salary, 
min(salary) as Lowest_salary, 
max(salary) as Highest_salary, 
sum(salary) as Total_salary 
from EMP_COPY;

--Task 2: NULL handling (COUNT(*) vs COUNT(column))
--Write a single query that displays COUNT(*), COUNT(commission_pct), and
--COUNT(DISTINCT department_id) from employees. Then explain in a comment why the three
--results differ.
select count(*), count(Commission_pct), count(distinct(department_id)) from EMPLOYEES;
-- COUNT(*) counts e*ery row in the table.
-- COUNT(com*ission_pct) counts only rows where*commission_pct is NOT NULL.
-- COU*T(DISTINCT department_id) counts u*ique department IDs and ignores NU*Ls.
-- Therefore all three values *re usually different.


--Task 3: GROUP BY with an aggregate
--Display each department_id with the number of employees, the average salary (rounded to 2
--decimals), and the highest salary in that department. Sort the result by department in ascending
--order.

SELECT
    department_id,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department_id
ORDER BY department_id ASC;

--Task 3: GROUP BY with an aggregate
--Display each department_id with the number of employees, the average salary (rounded to 2
--decimals), and the highest salary in that department. Sort the result by department in ascending
--order.
SELECT
    department_id,
    job_id,
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary
FROM employees
WHERE hire_date > DATE '2005-01-01'
  AND department_id IS NOT NULL
GROUP BY department_id, job_id;

--Task 4: GROUP BY with multiple columns and WHERE
--Show the number of employees and the total salary for each combination of department_id and
--job_id, but only for employees hired after 01-JAN-2005. Exclude employees who have no
--department.

SELECT
    department_id,
    job_id,
    COUNT(*) AS employee_count,
    SUM(salary) AS total_salary
FROM employees
WHERE hire_date > DATE '2005-01-01'
  AND department_id IS NOT NULL
GROUP BY department_id, job_id;


--Task 5: HAVING clause
--List the departments that have more than 5 employees and an average salary above 6000. Show
--the department ID, employee count, and average salary, sorted by average salary in descending
--order.

SELECT
    department_id,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 5
   AND AVG(salary) > 6000
ORDER BY AVG(salary) DESC;

--Task 6: DISTINCT vs GROUP BY and execution order
--1. Write two queries that both return the unique job_id values in employees, one using
--DISTINCT and one using GROUP BY.
SELECT DISTINCT job_id
FROM employees;

SELECT job_id
FROM employees
GROUP BY job_id;
--2. Write a query that uses WHERE, GROUP BY, HAVING, and ORDER BY together (for
--example, average salary per job for salaried employees earning over 3000, keeping only
--jobs with an average above 8000). Add a comment above each clause with its execution
--step number (FROM = 1, WHERE = 2, and so on).
--1. FROM
--2. WHERE
--3. GROUP BY
--4. HAVING
--5. SELECT
--6. ORDER BY

-- Step 5: SELECT
SELECT
    job_id,
    ROUND(AVG(salary), 2) AS average_salary

-- Step 1: FROM
FROM employees

-- Step 2: WHERE
WHERE salary > 3000

-- Step 3: GROUP BY
GROUP BY job_id

-- Step 4: HAVING
HAVING AVG(salary) > 8000

-- Step 6: ORDER BY
ORDER BY average_salary DESC;
--3. Explain in a comment why this query fails in Oracle:
--SELECT department_id, salary FROM employees GROUP BY department_id;
SELECT department_id, salary
FROM employees
GROUP BY department_id;
/*
This query fails because salary is neither included
in the GROUP BY clause nor used inside an aggregate function.

When GROUP BY is used, every selected column must either:
1. appear in GROUP BY, or
2. be used with an aggregate function such as AVG, SUM,
   MIN, MAX, or COUNT.

Oracle therefore raises:
ORA-00979: not a GROUP BY expression.
*/

SELECT
    department_id,
    AVG(salary)
FROM employees
GROUP BY department_id;


--Task 7: INSERT (single row, multiple rows, INSERT INTO SELECT)
--1. Insert one new row into dept_copy with all columns specified.
INSERT INTO dept_copy
    (department_id, department_name, manager_id, location_id)
VALUES
    (280, 'Cyber Security', NULL, 1700);
--2. Use INSERT ALL to add three new departments to dept_copy in one statement.
INSERT ALL
    INTO dept_copy
        (department_id, department_name, manager_id, location_id)
    VALUES
        (290, 'Artificial Intelligence', NULL, 1700)

    INTO dept_copy
        (department_id, department_name, manager_id, location_id)
    VALUES
        (300, 'Data Science', NULL, 1700)

    INTO dept_copy
        (department_id, department_name, manager_id, location_id)
    VALUES
        (310, 'Information Security', NULL, 1700)

SELECT * FROM dual;
--3. Create an empty table high_earners with CREATE TABLE high_earners AS SELECT
--employee_id, first_name, salary FROM employees WHERE 1=2;. Then use INSERT
--INTO ... SELECT to fill it with employees earning more than 10000.8
CREATE TABLE high_earners AS
SELECT employee_id, first_name, salary
FROM employees
WHERE 1 = 2;

INSERT INTO high_earners
    (employee_id, first_name, salary)
SELECT
    employee_id,
    first_name,
    salary
FROM employees
WHERE salary > 10000;


--Task 8: UPDATE (single column, multiple columns)
--1. In emp_copy, raise the salary of all employees in department 50 by 10%.
UPDATE emp_copy
SET salary = salary * 1.10
WHERE department_id = 50;
--2. Change the job_id and salary of one specific employee (for example, ID 100) in a single
UPDATE emp_copy
SET job_id = 'IT_PROG',
    salary = 25000
WHERE employee_id = 100;
--UPDATE statement.
--3. Verify both changes with a SELECT.
SELECT
    employee_id,
    first_name,
    department_id,
    salary
FROM emp_copy
WHERE department_id = 50;

SELECT
    employee_id,
    first_name,
    job_id,
    salary
FROM emp_copy
WHERE employee_id = 100;

--Task 9: UPDATE with REPLACE
--In emp_copy, the emails are stored without a domain. Update every email so it ends with
--@nu.edu.pk, for example SKING becomes SKING@nu.edu.pk. Then use REPLACE to change
--the domain of employees in department 90 to @fast.edu.pk.

UPDATE emp_copy
SET email = email || '@nu.edu.pk';

UPDATE emp_copy
SET email = REPLACE(
    email,
    '@nu.edu.pk',
    '@fast.edu.pk'
)
WHERE department_id = 90;

COMMIT;

--Task 10: DELETE vs TRUNCATE
--1. Delete a specific employee from emp_copy using their employee_id.
DELETE FROM emp_copy
WHERE employee_id = 206;
--2. Delete all employees with a salary below 3000 and confirm how many rows were
--removed.
SELECT COUNT(*) AS employees_to_delete
FROM emp_copy
WHERE salary < 3000;

DELETE FROM emp_copy
WHERE salary < 3000;
--3. Delete all remaining rows from dept_copy using DELETE, then run ROLLBACK and
--check that the rows are back.
DELETE FROM dept_copy;
ROLLBACK;
--4. Use TRUNCATE TABLE on high_earners. In a comment, explain why TRUNCATE
--cannot be rolled back the way DELETE can and why it is faster.

TRUNCATE TABLE high_earners;
/*
TRUNCATE removes all rows from a table.

Unlike DELETE, TRUNCATE is a DDL operation in Oracle and
causes an implicit COMMIT. Therefore, it cannot normally
be rolled back like DELETE.

TRUNCATE is generally faster than DELETE because it does
not delete rows individually. Instead, Oracle deallocates
the storage used by the table's data more efficiently.

DELETE:
- DML command
- Can use WHERE
- Can normally be rolled back before COMMIT
- Removes rows individually

TRUNCATE:
- DDL command
- Cannot use WHERE
- Causes an implicit COMMIT
- Cannot normally be rolled back
- Usually faster for removing all rows
*/



