create database cons;



#create table with constraints

create table students(stu_id int primary key, sname varchar(100) not null,
age tinyint , city varchar(100) default "bhopal", fees decimal(10,2),mobile varchar(20) unique,
check(age >= 18 and age<=60),
check(city in ("bhopal","gwalior" ,"indore")));

desc students;

#remove constraints
#remove primary key
#alter table tablename drop primary key;
alter table students drop primary key;
desc students;
alter table students modify stu_id int;
desc students;



#remove not null
#alter table tablename modify columnname datatype;
alter table students modify sname varchar(100);
desc students;


#remove default
#alter table tablename modify columnname datatype;
alter table students modify city varchar(100);
desc students;

#remove unique
#alter table tablename drop key uniquekeydefaultname;
alter table students drop key mobile;
desc students;

#add default
#alter table tablename modify columnname datatype default "dv";
alter table students modify city varchar(100) default "bhopal";
desc students;



#remove check table
#alter table tablename drop constarint checkconsdefaultname;
alter table students drop constraint students_chk_1;
alter table students drop constraint students_chk_2;



#add primary key
#alter table tablename add primary key (column name);
alter table students add primary key (stu_id);
desc students;


#add not null
#alter table tablename modify columnane datatype not null;
alter table students modify sname varchar(100) not null;
desc students;


#add unique 
#alter table tablename add unique(column name);

alter table students add unique (mobile);
desc students; 

#add check 
#alter table tablename add constraint check(column with constraint);
alter table students add constraint check(age >=18 and age<=60);
alter table students add constraint check(city in ("bhopal" ,"gwalior", "indore"));






