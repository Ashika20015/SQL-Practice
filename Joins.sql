select * from customers;
select * from orders;

create database db_joins;
use db_joins;

create table table1(id int);

create table table2(id int);

insert into table1(id) values
(1),(1),(1),(2),(3),(3),(3),(null);

insert into table2(id) values
(1),(1),(2),(4),(null),(null);

select * from table1;
select * from table2;

#cross = 48
#syntax:
# select columnlist from tablename cross join table2;

select * from table1 cross join table2;

#count 
select count(*) from table1 cross join table2;
#note = cross join with common column condition cross join behaves like inner join
select count(*) from table1 t1 inner join table2 t2 on t1.id= t2.id;


#inner join 
#syntax:
#select columnlist from tablename join/inner join table2name on commoncolumn condition;

select * from table1 t1 inner join table2 t2 on t1.id = t2.id;

#count
select count(*) from table1 t1 inner join table2 t2 on t1.id = t2.id;

#note:
#inner join with no common column condition inner join behaves  like cross join
select count(*) from table1 t1 inner join table2 t2;

#left join  