select * from employees;
-- Task 1: Employee Profile Card 
declare
v_emp_id number := 110;
firstname employees.first_name %type;
lastname EMPLOYEES.LAST_NAME %type;
salary EMPLOYEES.SALARY %type;
jobtitle JOBS.JOB_TITLE %type;
department DEPARTMENTS.DEPARTMENT_NAME %type;


begin
select first_name, last_name , salary, job_title, department_name into
    firstname,lastname,salary, jobtitle, department
   FROM employees e
   natural join (departments)
   natural join (jobs)
   where e.employee_id = v_emp_id;
    dbms_output.put_line('Name: '||firstname );
    dbms_output.put_line('Department: '||department);
    dbms_output.put_line('Salary: '||salary);
    dbms_output.put_line('Annual Salary: '||salary*12);
    dbms_output.put_line('bonus: '|| salary*(0.1));
end;
/

set SERVEROUTPUT ON;

-- Task 2: Salary Grade and Bonus Rate 
declare
    v_emp_id number := 101;
    e_name EMPLOYEES.FIRST_NAME %type;
    e_salary EMPLOYEES.SALARY %type;
    e_did EMPLOYEES.DEPARTMENT_ID %type;
    grade varchar2(10);
    bonus_per number;
    bonus_amount number;
    
begin
    select First_name, salary, department_id 
    into e_name, e_salary,e_did 
    from employees
    where employee_id = v_emp_id;
    
    if e_salary < 5000 then 
        grade := 'low';
    elsif e_salary <= 9999 then 
        grade := 'medium';
    elsif e_salary < 14999 then 
        grade := 'high';
    else
        grade := 'very high';
    end if;
    
    case
        when e_did = 90 then
            bonus_per := 15;
        when e_did = 80 then
            bonus_per := 10;
        when e_did = 50 then 
            bonus_per := 5;
        else
            bonus_per := 2;
        end case;
    bonus_amount := e_salary * (bonus_per/100);
    dbms_output.put_line(e_name);
    dbms_output.put_line(e_did);
    dbms_output.put_line(e_salary);
    dbms_output.put_line(grade);
    dbms_output.put_line(bonus_per);
    dbms_output.put_line(bonus_amount);
    
end;
/

--Task 3: Department Salary Report 
declare
    v_dept_id number := 60;
    avg_salary number;
    status VARCHAR2(30);
    e_count number;
    e_totalsalary number;
begin
    select avg(salary) into avg_salary 
    from employees where DEPARTMENT_ID = v_dept_id;
    
    for r in (select first_name,last_name, salary 
              from employees 
              where department_id = v_dept_id)
    loop
        e_count := e_count+1;
        e_totalsalary := e_totalsalary + r.salary;
        if r.salary > avg_salary then
            status:='Above Average';
        else
            status := 'Average';
        end if;
        dbms_output.put_line(r.first_name || ' ' || r.last_name);
        dbms_output.put_line(r.salary||' '||status);
    end loop;
    dbms_output.put_line('Total Salary: '|| e_totalsalary);
    dbms_output.put_line('Total Count: '|| e_count);
--    dbms_output.put_line();

end;
/

create or replace procedure get_employee_info(
    e_id in number,
    e_name out varchar2,
    e_salary out number,
    e_deptname out varchar2
)
    IS
    begin
    select first_name, salary, department_name
    into e_name, e_salary, e_deptname
    from employees
    natural join (departments)
    where employee_id = e_id;
end;
/

declare 
    e_id number :=178;
    e_name employees.first_name %type;
    e_salary number;
    e_deptname departments.department_name %type;
begin
    get_employee_info(e_id, e_name, e_salary, e_deptname);
    dbms_output.put_line('e_id '|| e_id);
    dbms_output.put_line('e_name '|| e_name);
    dbms_output.put_line('e_salary '|| e_salary);
    dbms_output.put_line('e_deptname '|| e_deptname);
    
exception
    when NO_DATA_FOUND then 
        dbms_output.put_line(e_id||' employees not found');
end;
/


--select avg(salary) from employees
--where department_id  is NULL;

select employee_id from employees
where department_id  is NULL;

-- Task 5: Salary Raise Procedures 

create or replace procedure apply_raise(
    p_salary in out number,
    p_percent in number
)
IS
old_salary number;
begin
    old_salary := p_salary;
    p_salary := p_salary + (p_salary*(p_percent/100));
    dbms_output.put_line('Old salary: '||old_salary);
    dbms_output.put_line('New salary: '||p_salary);
end;
/

create or replace procedure raise_employee_salary(
    e_id in number,
    p_percent in number
)
IS
    p_salary number;
begin
    if p_percent >=20 then
        dbms_output.put_line('percent should be <= 20');
    else 
        select salary into p_salary from EMPLOYEES where employee_id = e_id;
        apply_raise(p_salary,p_percent);
        update employees set salary = p_salary where employee_id = e_id;
        
    end if;
exception 
    when NO_DATA_FOUND then
        dbms_output.put_line(e_id||' Not found');
end;
/


select first_name, salary from employees where employee_id = 101;

exec RAISE_EMPLOYEE_SALARY(101, 10);

select first_name, salary from employees where employee_id = 101;

rollback;
