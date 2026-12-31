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

#left join --
#inner join + remaining value of left table
select * from table1 t1 left join table2 t2 on t1.id = t2.id;


#left exclusive join
select * from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;

#count
select count(*) from table1 t1 left join table2 t2 on t1.id = t2.id
where t2.id is null;
 
#right join -- inner join +remaining value of right table
select * from table1 t1 right join table2 t2 on t1.id = t2.id;
 
#right exclusive join:
select * from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;
  
#count
select count(*) from table1 t1 right join table2 t2 on t1.id = t2.id
where t1.id is null;


#full join --
#inner join + remaining value of left table + remaining value right table
# left join union all right exclusive join

select * from table1 t1 left join table2 t2 on
t1.id = t2.id 
union all 
select * from table1 t1 right join table2 t2 on
t1.id = t2.id where t1.id is null;

select count(*) from table1 t1 left join table2 t2 on
t1.id = t2.id 
union all 
select count(*) from table1 t1 right join table2 t2 on
t1.id = t2.id where t1.id is null;


#full join
# right join + left exclusive join
select * from table1 t1 left join table2 t2 on
t1.id = t2.id where t2.id is null
union all 
select * from table1 t1 right join table2 t2 on
t1.id = t2.id ;

select count(*) from table1 t1 left join table2 t2 on
t1.id = t2.id where t2.id is null
union all 
select count(*) from table1 t1 right join table2 t2 on
t1.id = t2.id ;


#natural join
select * from table1 natural join table2;
select count(*) from table1 natural join table2;

alter table table2 rename column id to eid;
select * from table1 natural join table2;
select count(*) from table1 natural join table2;

alter table table2 rename column eid to id;

use dummy;
#CJ
select count(*) from customers  cross join orders;
#39772

#IJ
select count(*) from customers cs inner join orders o on cs.customernumber =o.customernumber;
#326

#LJ
select count(*) from customers cs left join orders o on cs.customernumber =o.customernumber;
#350

#RJ
select count(*) from customers cs right join orders o on cs.customernumber =o.customernumber;
#326


#FJ
select count(*) from customers cs left join orders o on 
cs.customernumber =o.customernumber
union all 
select count(*) from customers cs right join orders o on
cs.customernumber = o.customernumber where cs.customernumber is null;
#350


#RE
select count(*) from customers cs right join orders o on
cs.customernumber = o.customernumber where cs.customernumber is null;
#0


#LE
select count(*) from customers cs left join orders o on 
cs.customernumber =o.customernumber where o.customernumber is null;
#24

#NJ
select count(*) from customers natural join orders;
#326




#___________________________SELF JOIN___________________________
select * from
