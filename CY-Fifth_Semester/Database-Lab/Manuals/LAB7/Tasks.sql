select * from employees;
select* from departments;

select e.First_name, d.department_Name
from employees e
inner join departments d
on e.department_id = d.department_id;

select e.first_name,d.department_name
from employees e
left outer join departments d
on e.department_id = d.department_id;

select e.First_name, d.department_name 
from employees e
left join departments d
on e.department_id = d.department_id;

select e.First_name, d.department_name 
from employees e
right join departments d
on  e.department_id = d.department_id;

SELECT FIRST_NAME, LAST_NAME, LOCATION_ID 
FROM EMPLOYEES 
right JOIN DEPARTMENTS 
USING (DEPARTMENT_ID); 

select * from employees ;
--where MANAGER_ID is not null;
