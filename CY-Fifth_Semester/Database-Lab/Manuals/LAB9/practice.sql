CREATE TABLE students (
student_id NUMBER PRIMARY KEY,
student_name VARCHAR2(30),
gpa NUMBER(3,2));

CREATE TABLE student_audit (
old_gpa NUMBER(3,2),
new_gpa NUMBER(3,2),
student_id NUMBER,
user_name VARCHAR2(30),
entry_date DATE,
operation VARCHAR2(10));

create or replace trigger trg_student_audit
before insert or update or delete on students
for each row 
enable 
declare
    v_user varchar(30);
begin
    select user into v_user from dual;
if inserting then
    insert into STUDENT_AUDIT values
    (NULL,:new.gpa,:new.student_id,v_user,sysdate, 'Insert');
elsif updating then
    insert into Student_audit values
    (:old.gpa,:new.gpa,:old.student_id, v_user, sysdate, 'update');
end if;
end;
/
set SERVEROUTPUT ON;
insert into students values(1,'Afsar', 3);
insert into students values(2,'Ali', 4);
update students set gpa = 3 where student_name = 'Ali';
commit;

select * from STUDENT_AUDIT;

drop table students;
drop table student_audit;
-- task 2
CREATE TABLE staff ( 
staff_id   NUMBER PRIMARY KEY, 
staff_name VARCHAR2(30), 
salary     NUMBER(8)); 


create or replace trigger trg_salary_guard
before insert or update on staff
for each row 
enable 
declare
    v_user varchar(30);
begin
    select user into v_user from dual;
    if inserting and :new.salary >100000 then
        Raise_application_error(-20001,'Salary cant be > 100000');
    elsif updating and :new.salary < :old.salary then
        raise_application_error(-20002,'new salary should be greater');
    end if;
end;
/
set SERVEROUTPUT ON;
INSERT INTO staff VALUES (1, 'Hamza', 50000); 
INSERT INTO staff VALUES (2, 'Ayesha', 700000); 
COMMIT; 

drop table staff;


-- task 3
create table library_books(
    book_id Number primary key,
    title varchar2(30),
    added_on date,
    added_by varchar2(30)
);
create sequence book_seq start with 1 increment by 1;

create or replace trigger trg_book_id
before insert on library_books
for each row
begin
    :New.book_id := BOOK_SEQ.NEXTVAL;
    :new.added_on := sysdate;
    :new.added_by := user;
end;
/
insert into LIBRARY_BOOKS(title) values('the road');

select * from LIBRARY_BOOKS;

insert all 
into LIBRARY_BOOKS(title)values('How are you')
into library_books(title)values('hello')
select * from dual;

-- 4

CREATE TABLE orders ( 
order_id      NUMBER PRIMARY KEY, 
customer_name VARCHAR2(30), 
amount        NUMBER(8,2)); 

CREATE TABLE deleted_orders ( 
order_id      NUMBER, 
customer_name VARCHAR2(30), 
amount        NUMBER(8,2), 
deleted_by    VARCHAR2(30), 
deleted_on    DATE);

insert all 
into orders values(101,'Zain', 500)
into orders values(102, 'Hira',2500)
into orders values(103,'Usman',1000)
select * from dual;

create or replace trigger trg_archive_orders
after delete on orders
for each row 
enable
begin
    if deleting and :old.amount >= 1000 then 
    insert into DELETED_ORDERS values(:old.order_id, :old.customer_name, :old.amount,user, sysdate);
    DBMS_output.put_line('Archived '||:old.order_id);
end if;
end;
/

delete from orders where order_id = 101;
delete from orders where order_id = 102;
commit;

-- task 5

CREATE TABLE ddl_log ( 
ddl_date    DATE, 
ddl_user    VARCHAR2(30), 
object_type VARCHAR2(30), 
object_name VARCHAR2(30), 
operation   VARCHAR2(30));


create or replace trigger trg_ddl_watch 
after ddl on schema
begin
    insert into ddl_log values (sysdate, user, ora_dict_obj_type, ora_dict_obj_name,ora_sysevent);
end;
/

alter trigger trg_ddl_watch enable;

insert into LIBRARY_BOOKS(title) values('Ict');
commit;
select * from DDL_LOG;

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'TRG_DDL_WATCH';

CREATE TABLE test123(
    id NUMBER
);
