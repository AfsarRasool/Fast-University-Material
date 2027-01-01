

/* =========================================================
Task 1:
   Display all possible combinations of job titles and
   department names.
   ========================================================= */
SELECT j.job_title,
       d.department_name
FROM jobs j
CROSS JOIN departments d;


/* =========================================================
Task 2:
   Display all combinations of region names and country names,
   using aliases for both tables.
   ========================================================= */
SELECT r.region_name,
       c.country_name
FROM regions r
CROSS JOIN countries c;


/* =========================================================
Task 3:
   Display each employee's first name, last name,
   and department name.
   ========================================================= */
SELECT e.first_name,
       e.last_name,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


/* =========================================================
   Task 4:
   Display each employee's full name, job title,
   and salary, sorted by salary in descending order.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS full_name,
       j.job_title,
       e.salary
FROM employees e
INNER JOIN jobs j
ON e.job_id = j.job_id
ORDER BY e.salary DESC;


/* =========================================================
   Task 5:
   Display department name, city, and country ID
   for every department.
   ========================================================= */
SELECT d.department_name,
       l.city,
       l.country_id
FROM departments d
INNER JOIN locations l
ON d.location_id = l.location_id;


/* =========================================================
Task 6:
   Display employee name, department name,
   job title, and city for all employees.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name,
       j.job_title,
       l.city
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
INNER JOIN jobs j
ON e.job_id = j.job_id
INNER JOIN locations l
ON d.location_id = l.location_id;


/* =========================================================
Task 7:
   Display employees who work in the 'Sales'
   or 'IT' department.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id
WHERE d.department_name IN ('Sales', 'IT');


/* =========================================================
   Task 8:
   Using NATURAL JOIN, display first name,
   last name, and department name of all employees.
   ========================================================= */
SELECT first_name,
       last_name,
       department_name
FROM employees
NATURAL JOIN departments;


/* =========================================================
   Task 9:
   Using the USING clause, display employee first name,
   job title, and minimum salary for the job.
   ========================================================= */
SELECT first_name,
       job_title,
       min_salary
FROM employees
JOIN jobs
USING (job_id);


/* =========================================================
Task 10:
   Display each employee's name along with
   their manager's name.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       m.first_name || ' ' || m.last_name AS manager_name
FROM employees e
JOIN employees m
ON e.manager_id = m.employee_id;


/* =========================================================
Task 11:
   Display employees who earn more than their manager,
   showing both salaries.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       e.salary AS employee_salary,
       m.first_name || ' ' || m.last_name AS manager_name,
       m.salary AS manager_salary
FROM employees e
JOIN employees m
ON e.manager_id = m.employee_id
WHERE e.salary > m.salary;


/* =========================================================
Task 12:
   Left Outer Join
   Display all employees and their department names,
   including employees without a department.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name
FROM employees e
LEFT OUTER JOIN departments d
ON e.department_id = d.department_id;


/* =========================================================
Task 13:
   Right Outer Join
   Display all departments and their employees,
   including departments that have no employees.
   ========================================================= */
SELECT d.department_name,
       e.first_name || ' ' || e.last_name AS employee_name
FROM employees e
RIGHT OUTER JOIN departments d
ON e.department_id = d.department_id;


/* =========================================================
Task 14:
   Full Outer Join
   Display all employees and all departments,
   matched where possible.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;


/* =========================================================
   Task 14 (Count rows having NULL on either side)
   ========================================================= */
SELECT COUNT(*) AS null_rows
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id
WHERE e.employee_id IS NULL
   OR d.department_id IS NULL;


/* =========================================================
   Task 15:
   Self Outer Join
   Display every employee with their manager's name,
   including employees with no manager.
   ========================================================= */
SELECT e.first_name || ' ' || e.last_name AS employee_name,
       NVL(m.first_name || ' ' || m.last_name,
           'No Manager') AS manager_name
FROM employees e
LEFT OUTER JOIN employees m
ON e.manager_id = m.employee_id;