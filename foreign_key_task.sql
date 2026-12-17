create database db_office100;
use db_office100;

create table department(did int primary key, dname varchar(100));
desc department;

create table emp(eid int primary key, ename varchar(100), dept_id int , foreign key(dept_id)
references department (did));

desc emp;

alter table emp drop foreign key emp_ibfk_1;
alter table emp drop key dept_id;
desc emp;

alter table emp add foreign key (dept_id) references department (did);

desc emp;
