#order by is a clause which is used to arrange / sort records (row) either in ascending 
#order or descending order
#by default order by clause sort data in ascending order
# syntax
#select columnlist/* from tablename
#order by columnname{asc/desc};

#order of execution
#from--->select ---->order by
#column aliasing will work on order by clause due to work of execution ,order by
#executed select command.


#wasq to fetch customernumber, customername,city,tate, country,creditlimit from
#customers and sort the data by creditlimit in desc order?


select customernumber,customername,city,state ,country,creditlimit from
customers
order by creditlimit  desc;



#wasq to fetch employeenumber, empfullname,jobtitle,officecode from employees table
#and sort the records by firstname in asc?

select employeenumber,concat(firstname," ",lastname) as empfullname,jobtitle,
officecode from employees 
order by firstname asc;

#wasq to fetch ordernumber,orderdate, shippeddate,status from orders
#and sort the record by order placed most recent one to least recent one?

select ordernumber,orderdate ,shippeddate,status from orders
order by orderdate desc;



#order by with null values
#wasq to fetch customernumber,customername,city,state, country from customers and sort 
#the data by state in asc?

select customernumber,customername,city,state,country
from customers
order by state asc;


#order by clause with col aliasing

#wasq to fetch ordernumber, productcode, and ordervaluefrom orderdetails
#table and sort the data by ordervalue in desc

select ordernumber,productcode,quantityordered*priceeach as ordervalue
from orderdetails
order by ordervalue desc;