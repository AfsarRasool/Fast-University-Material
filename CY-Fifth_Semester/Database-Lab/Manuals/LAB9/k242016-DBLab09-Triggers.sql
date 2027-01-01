-- DML trigger: on insert event

create table superheroes(
    sh_name varchar2(30)
);


set SERVEROUTPUT ON;

create or replace TRIGGER bi_superheroes
Before INSERT on superheroes
for each row 
enable
declare
    v_user varchar2(30);
begin
    select user into v_user from dual;
    DBMS_OUTPUT.PUT_LINE('You just inserted a row MR. ' || v_user);
end;
/

insert all 
into superheroes(sh_name) values ('Batman')
into superheroes(sh_name) values('Superman')
select * from dual;
commit;

insert into superheroes(sh_name) values('Black');
commit;

select * from superheroes;delete from superheroes;

SELECT trigger_name, status
FROM user_triggers
WHERE trigger_name = 'BI_SUPERHEROES';


drop trigger bi_superheroes;



-- creating a trigger for delete

create or replace trigger bd_superheroes
before delete on superheroes
for each row
enable
declare
    v_user varchar2(30);
begin
    select user into v_user from dual;
    DBMS_OUTPUT.PUT_LINE('You just deleted MR. ' || v_user);
end;
/

