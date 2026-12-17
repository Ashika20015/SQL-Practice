#DDL- Data Definition Language
#Create
#CREATE DATABASE
#CREATE DATABASE databasename;

CREATE DATABASE db100;

USE db100;

#create table without constraints
#syntax
#create table tablename(col1name dt,col2name dt.....alter
#.......colNname dt);

CREATE TABLE student(sid int,sname varchar(50),city varchar(100),
dob date,fees decimal(10,2),mobile varchar(20));

desc students;

#rename table
#rename table oldtablename to newtablename;
rename table students to stu;
desc stu;


#alter
#add column to an existing table(structure)
#alter table tablename add column colname datatype;

alter table stu add column gender varchar(10);
desc stu;

#remove column from an existing table
#alter table tablename drop column colname;
alter table stu drop column city;
desc stu;

#rename col
#alter table tablename rename column cololdname to colnewname;

alter table stu rename column sid to stu_id;
desc stu; 

#change datatype
#alter table tablename modify columnname newdatatype;

alter table stu modify stu_id tinyint;

alter table stu modify dob datetime;

alter table stu modify sname varchar(100);

alter table stu modify fees decimal(8,2);

desc stu;