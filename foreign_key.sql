create database lotus;
use lotus;

create table products(pid int primary key, pname varchar(100),
price decimal(10,2));

create table users(uid int primary key, uname varchar(100),
city varchar(100));

#create table tablename(col1name datatype ,col2name datatype,
#........colNname datatype, foreign key (col2name) references 
#parenttablename(primary key colname));

create table orders(oid int primary key, pid int, 
userid int , foreign key (userid) references users(uid));

desc orders; 

#add foreign key to an existing table
#alter table tablename add foreign key (columnname)
#references parenttablename(primary key colname);

alter table orders add foreign key(pid)
references products(pid);

desc orders;

#remove foreign key from an existing table
#alter table tablename drop foreign key foreignkdefaultname;
#alter table tablename drop key userid;

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

desc orders;


alter table orders drop foreign key orders_ibfk_2;
alter table orders drop key pid;

desc orders;

alter table orders add foreign key (userid) references users(uid);
desc orders;

#insert into parent table (users)

insert into users(uid,uname,city) values
(1,"A","X"),(2,"B","Y"),(3,"C","X"),(4,"D","X"),
(5,"E","Y"),(6,"F","X");

SELECT * FROM users;

#insert into child table orders

insert into orders(oid,pid,userid) values
(101,201,1);

select * from orders;
insert into orders(oid,pid,userid) values
(102,201,20);
#error -because userid (20) does not exist in parent table

insert into orders(oid,pid, userid) values
(102,201,2),(103,202,1),(104,203,3),(105,203,4),
(106,203,2),(107,201,1),(108,202,4);

select * from orders;


#delete from parent table (users)
delete from users where uid= 6;
select * from users;

delete from users where uid = 1;
#error - uid(1) also exist in child table

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

alter table orders add foreign key (userid) references users (uid) on delete set null;

delete from users where uid =1;
select * from users;
select * from orders;


#delete from child table
delete from orders where oid = 104;
select * from orders;
