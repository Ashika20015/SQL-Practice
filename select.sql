select 10*10;

select 1+3;

select now();

select concat("decode"," ","data"," ","academy")as fullname;

#select ....from
#syntax
#select */columnlist/expression/function from tablename;

#order of execution
#from ------> select

#wasq to fetch customer's detail from customer table?


use dummy;

select * from customers;


#wasq to fetch productcode,productname, productline,msrp,buyprice from
#PRODUCTS table?

select productcode,productname,productline,msrp,buyprice from products;

#wasq to fetch ordernumber,productcode,and ordervalue from orderdetails table?

select ordernumber,productcode, quantityordered * priceeach as ordervalue 
from orderdetails;


#wasq to fetch employeenumber,emplfullname,jobtitle,officecode from
#employees table?



#ctrl + B
SELECT 
    employeenumber,
    CONCAT(firstname, ' ', lastname) AS empfullname,
    jobtitle,
    officecode
FROM
    employees;
    
#wasq to fetch customernumber, contactfullname, city, state, country,
#creditlimit from customers?

select customernumber,concat(contactfirstname," ",contactlastname) as contactfullname,city,state,country,creditlimit
from customers;


#wasq to fetch ordernumber, orderdate, shippeddate, status from orders table?
select ordernumber,orderdate,shippeddate,status from orders;


#wasq to fetch customers payment details from payment table?
select * from payments;

#wasq to fetch ordernumber, ordervalue, and orderline from orderdetails table?
select ordernumber, quantityordered*priceeach as ordervalue ,orderlinenumber from orderdetails;

