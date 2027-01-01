-- T1
create table Deparments(
Department_ID int,
Department_Name varchar(20),
Location varchar(50)
);

-- T2
create table Employees(
Employee_ID int,
FirstName varchar(30),
LastName varchar(30),
Age int,
Email varchar(50),
Salary decimal(10,2),
HireDate date,
Department_ID int
);

-- T3
insert into Deparments values(1,'CS','AB1');
insert into Employees values(1,'Afsar','Rasool',20,'afsar@gmail.com',100,to_date('2026-9-7','YYYY-MM-DD'),1);
select * from Employees;
select * from Deparments;

-- T4
alter table deparments rename to Departments;
insert into Departments
values
(2,'Cybersecurity','AB2');

--INSERT INTO EMPLOYEES
--(EMPLOYEE_ID, FirstName, LastName, age, email, salary, hiredate, department_ID)
--VALUES
--(2, 'John', 'Smith', 28, 'john.smith@email.com', 55000, '2023-01-15', 1),
--(3, 'Emma', 'Johnson', 32, 'emma.johnson@email.com', 68000, '2022-07-20', 2),
--(4, 'Michael', 'Brown', 26, 'michael.brown@email.com', 50000, '2024-03-10', 1),
--(5, 'Sophia', 'Davis', 35, 'sophia.davis@email.com', 75000, '2021-11-05', 2);

INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FirstName, LastName, age, email, salary, hiredate, department_ID)
VALUES
(2, 'John', 'Smith', 28, 'john.smith@email.com', 55000, DATE '2023-01-15', 1);

INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FirstName, LastName, age, email, salary, hiredate, department_ID)
VALUES
(3, 'Emma', 'Johnson', 32, 'emma.johnson@email.com', 68000, DATE '2022-07-20', 2);

INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FirstName, LastName, age, email, salary, hiredate, department_ID)
VALUES
(4, 'Michael', 'Brown', 26, 'michael.brown@email.com', 50000, DATE '2024-03-10', 1);

INSERT INTO EMPLOYEES
(EMPLOYEE_ID, FirstName, LastName, age, email, salary, hiredate, department_ID)
VALUES
(5, 'Sophia', 'Davis', 35, 'sophia.davis@email.com', 75000, DATE '2021-11-05', 2);
select * from Employees;

-- T5
alter table Departments add constraint T5 primary key (department_id);
alter table Employees add constraint T5_emp primary key (employee_id);


-- T6
select * from Employees order by employee_id asc;
alter table Employees add CONSTRAINT T6 foreign key (DEPARTMENT_ID) references Departments(DEPARTMENT_ID);
insert into EMPLOYEES 
values 
(6,'Nam','Sec',33,'nam@gmail.com',2000,DATE '2021-10-10',6);
select * from DEPARTMENTS;

-- T7
alter table employees modify FirstName varchar(30) Not NULL;
insert into employees (
    employee_id,
    firstname,
    lastname,
    age,
    email,
    salary,
    hiredate,
    department_id
)
values
(6,'','',50,'emil.@gmail.com',10,date '2020-10-10',1);
-- alter table employees add constraint T7 email Unique;
alter table employees modify email unique;
insert into EMPLOYEES values 
(7,'Nam','Sec',33,'nam@gmail.com',2000,DATE '2021-10-10',2);
alter table Employees add gender char(1);
select * from employees order by EMPLOYEE_ID asc;

-- T8
alter table employees add constraint T8_age check(age>=18);
alter table employees add status varchar(10);
alter table employees modify status default 'Active' ;
insert into EMPLOYEES (
    employee_id, firstname, lastname, age, email,salary, hiredate, department_id
)
values 
(8,'Sahan','jefenu',10,'sahan@gmail.com',40000,date '2020-10-23',1);

-- T9
alter table employees add PhoneNumber varchar(15);
alter table Departments drop column location;
alter table employees modify age smallint;

-- T10
alter table employees rename to Staff;
select * from STAFF order by EMPLOYEE_ID;

drop table staff;
drop table departments;
