select * from students;
Select * from students s Order by s.name;
alter table students add city varchar2(30);
alter table students drop COLUMN city;
alter table students rename column emails to email;
alter table students modify email varchar2(50);
update students set emails = 'afsar@exmple.com' where ID = 4016;

select * from superheroes;
delete from students where id = 4016;
delete superheroes where s_name = 'flash';
rollback;

select dept_id, count(id) from students 
--where dept_id is not NULL
where dept_id = 1001
group by dept_id 
order by dept_id;

select * from department;

select name, dept_name
from students s
--natural join department;
join department d
on s.dept_id = d.dept_id;

select * from employees;
select first_name, salary from employees e
where salary > 
    (select avg(salary) from employees i where i.department_id = e.department_id);
    
    
-- manager with teams, avgsalary of team
select * from employees;
select first_name, (select count(manager_id) from employees i where i.manager_id = e.employee_id) as team 
,trunc((select avg(salary) from employees i where i.manager_id = e.employee_id)) as avg_salary from employees e
where (select count(manager_id) from employees i where i.manager_id = e.employee_id) > 0;

--
select * from jobs;
select * from employees;
select first_name, salary, e.JOB_ID, job_title, round((select avg(salary) from employees k where k.job_id = e.job_id),1) as job_avg_salary,department_name, trunc((sysdate - Hire_date)/365) as experience from employees e
join jobs j on e.job_id = j.JOB_ID
join departments d on e.DEPARTMENT_ID = d.department_id
where salary> (select avg(salary) from employees i where e.department_id = i.department_id);
