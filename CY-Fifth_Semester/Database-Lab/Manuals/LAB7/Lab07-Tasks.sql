--1
select department_name,job_title
from departments d
cross join jobs j;

--2
select region_name, country_name 
from regions 
cross join countries;

--3
select first_name, department_name
from employees
inner join departments
using (department_id); -- both tbl have same common column name.

--4
select * from employees;
--select concat(first_name,' ', Last_name) as full_name,
select first_name||' '||Last_name as full_name,
job_title, salary
from employees
join jobs
using (job_id);

--5
select * from locations;
select * from departments;
select department_name, city, country_id 
from DEPARTMENTS
join LOCATIONS
using (location_id);

--6
select * from locations;
select * from departments;
select * from employees;

select e.first_name, d.department_name, j.job_title, city
from employees e
inner JOIN departments d
    using (department_id)
inner join jobs j
    using(job_id)
inner join locations
    using(location_id);

--7
select first_name, department_name 
from employees e

inner join DEPARTMENTS d
on e.department_id = d.department_id
where department_name = 'Sales' or department_name = 'IT'
;