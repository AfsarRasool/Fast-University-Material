select * from EMPLOYEES;
--T1
SELECT EMPLOYEE_ID,
FIRST_NAME,
LAST_NAME,
JOB_ID,
SALARY
FROM employees;

--T2
select * from EMPLOYEES
where JOB_ID = 'IT_PROG';

--3. Display the employee ID, name, and salary of employees whose salary is greater than 10,000.
select employee_id, first_name, SALARY from EMPLOYEES
where salary > 10000;


--4. Display the employee ID, name, and salary of employees whose salary is less than 5,000. 
select employee_id, first_name, SALARY from EMPLOYEES
where salary < 5000;

--5. Display all employees whose salary is greater than or equal to 8,000. 

select * from EMPLOYEES
where SALARY>=8000;

--6. Display all employees whose salary is less than or equal to 4,000. 
select * from EMPLOYEES
where SALARY<=4000;

--7. Display all employees whose department ID is not 80. 
select * from EMPLOYEES
where EMPLOYEE_ID != 80;

--8. Display the employee ID, first name, and commission percentage of employees whose 
select * from EMPLOYEES
where COMMISSION_PCT >0.1;

--9. Display the first name, last name, and department ID of employees who belong to 
--department 60. 
select * from EMPLOYEES
where DEPARTMENT_ID = 60;

--10. Display employees whose salary is: 
-- Greater than or equal to 5,000  
-- Less than or equal to 10,000  
select * from EMPLOYEES
where SALARY>=5000 or SALARY<=10000;
--11. Display the first name, last name, and salary of employees whose job ID is SA_REP. 
select * from EMPLOYEES
where JOB_ID = 'SA_REP';

--12. Display employees whose manager ID is 100. 
select * from EMPLOYEES
where MANAGER_ID = 100;
--13. Display employees whose: 
-- Salary is greater than 5,000  
-- Department ID is 50  
select * from EMPLOYEES
where SALARY >5000 and DEPARTMENT_ID = 50;
--14. Using the DEPARTMENTS table, display: 
-- Department ID  
-- Department Name  
-- Manager ID  
select Department_ID,Department_Name,Manager_ID from DEPARTMENTS;

--15. Only display departments whose manager ID is greater than 100.
select * from DEPARTMENTS 
where MANAGER_ID > 100;


