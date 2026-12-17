create database croma_db;


use croma_db;

create table products(pro_id int, pro_name varchar(100),pro_categogry varchar(100),
buy_price decimal(8,2),quantity int);

desc products;

rename table products to pro;

alter table pro add column expiry_date date;

desc pro;

alter table pro drop column quantity;

alter table pro rename column pro_id to p_id;

alter table pro modify pro_categogry varchar(50);

insert into pro(p_id, pro_name,pro_categogry,buy_price,expiry_date)
values
(101,"earphones","electronics",1200,"2028-05-01");

insert into pro(p_id,pro_name,pro_categogry,buy_price,expiry_date)
values
(102,"mobile charger","accessories", 1800,"2030-01-01"),
(103,"keyboard","computer accessories",5000,"2033-01-01"),
(104,"mouse","computer accessories",2500,"2033-05-01");


select * from pro;

insert into pro set p_id =105, pro_name = "bluetooth speaker", pro_categogry = "audio",
buy_price = 7000, expiry_date = "2030-01-01";

select * from pro;

update pro set pro_name ="mobile_charger"
where p_id = 102;

set sql_safe_updates =0;

update pro set pro_name = "bluetooth_speaker" , pro_categogry = "Speaker", buy_price = 10000,
expiry_date = "2035-08-01"
where p_id = 105;

update pro set expiry_date = "2035-05-08";

select * from pro;

delete from pro where p_id = 105;

select * from pro;

start transaction;

delete from pro;
rollback;


truncate table pro;
select * from pro;

drop table pro;

drop database croma_db;
