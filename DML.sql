#DML - data manipulation language works on datavalue/record
#insert
#standard insertion
#single record insertion


#insert into tablename(col1,col2,col3....colN)values
#(v1,v2,v3....vN);
insert into stu(stu_id,sname,dob,fees,mobile,gender)Values

(101,"abc","2000-01-01",35000, "+917509098418","Female");

select * from stu;
#multi record insertion
insert into stu(stu_id,sname,dob,fees,mobile,gender)values
(102,"def","2000-02-27",36000,"+911234567890","F"),
(103,"ghi","2000-05-30",38000,"+917747091433","F"),
(104,"jkl","2005-10-30",37000,"917999726610","M");

select * from stu;

#extension based insertion
#insert into tablename set col1name=dv1, col2name = dv2,.....colNname =dvN;

insert into stu set stu_id = 105, sname = "xyz", dob= "2004-11-15",fees = 40000,
mobile ="+919691805089",gender ="F";
select * from stu;


#update
#update tablename set colname = new datavalue,
#where colname = dv;

update stu set sname ="Aman"
where stu_id = 101;

set sql_safe_updates =0;

select * from stu; 


update stu set sname="MSD", fees = 40000,gender = "M"
where stu_id = 102;

select * from stu;

update stu set fees = 40000;


#delete 
#delete from tablename where colname = dv;

delete from stu where stu_id = 103;
start transaction;
delete from stu where stu_id = 102;
rollback;

start transaction;
delete from stu;
select * from stu;
rollback;
