--SINGLE-ROW SUBQUERIES 
--1. Budget review: Display employees who earn more than the average salary of the 
--Purchasing department (30). 
--2. Org chart: Display the job title of the highest-paid employee. 
--3. Long-service awards: Display employees who were hired before the earliest hire date in 
--the Sales department (80).

select * from employees
where salary > (select Avg(salary) from employees where DEPARTMENT_ID = 30);

select Job_id from employees where salary = (select max(salary) from employees);

select * from employees 
where HIRE_DATE <
(select min(hire_date) from employees
where DEPARTMENT_ID = 80);

--IN 
--4. Regional report: Display employees who work in departments located in cities whose 
--names start with ‘S’. 
--5. Career history: Display employees who previously worked in department 80, according 
--to job_history. 
--6. Team lookup: Display employees who report to a manager working in the Executive 
--department (90). 

select * from DEPARTMENTS;
select * from LOCATIONS;
select * from employees
where department_id in (select department_id from departments 
                        where location_id in (select location_id from locations where city like 'S%')
                        ); 

--5 
select * from job_history;
select * from job_history where DEPARTMENT_ID = 80;

--6
select * from employees where department_id = 90;

--ANY 
--7. Pay-grade check: Display employees who earn less than at least one department manager. 
--8. Seniority: Display employees who were hired earlier than at least one employee in the 
--Finance department (100).

--7
select * from employees where salary < ANY 
                                        (select salary from employees where employee_id in 
                                        (select MANAGER_ID from employees)
                                        );
--8 
select * from employees 
where hire_date < any (select hire_date from employees where department_id = 100);

--ALL 
--9. Top earners: Display employees who earn more than every employee in the Shipping 
--department (50). 
--10. Newest joiners: Display employees who were hired after every employee in the 
--Accounting department (110). 
--11. Entry-level check: Display employees who earn less than every Finance Manager 
--(FI_MGR) and Accounting Manager (AC_MGR) salary.
 --9 
 select * from employees where salary > all (select salary from employees where department_id = 50);

-- 10
select * from employees where hire_date > all (select hire_date from employees where department_id = 110);

--11
select *  from employees where salary < all (select salary from employees where job_id like 'FI_MGR' or job_id like 'AC_MGR');

--EXISTS 
--12. Manager directory: Display employees who have at least one direct report. 
--13. Job movers: Display employees who have at least one record in job_history. 
--14. Active locations: Display locations that have at least one department. 

--12
select * from employees;
select * from employees e
where exists(
            select 1 from employees where e.employee_id = manager_id);
--13
select * from JOB_HISTORY;
select * from employees e 
where exists (select 1 from JOB_HISTORY where e.employee_id = employee_id);
--14
select * from locations;
select * from departments;
select * from EMPLOYEES;
select city from locations l
where exists (select 1 from departments where l.LOCATION_ID = location_id);

--NOT EXISTS 
--15. Vacant departments: Display departments that currently have no employees. 
--16. Individual contributors: Display employees who do not manage anyone. 
--17. Unfilled roles: Display jobs that no employee currently holds.

--15
select * from departments d
where not exists(select 1 from employees where d.department_id = department_id);

select * from employees 
where department_id = 180;

--16
select * from employees e
where not exists(select 1 from employees where e.employee_id = manager_id);
-- 17
select * from jobs j where not exists(select 1 from employees where j.JOB_id = job_id);
