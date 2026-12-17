#where : it is a clause which is used to filter records/rows on the basis of specific column conditions.

#syntax:
#select columnlist/* from tablename where search condition order by columnname{asc/desc};

#order of execution:
#from------->where----->select------>order by

#column alising cannot be used in where clause due to order of execution, where executed before select
#command/clause ,where column aliases are defined. 



use dummy;


#where with comparision operator
#wasq to fetch customernumber,customername ,city,state,country,creditlimit from customers table only fetch the details 
#of a customer who belongs to usa?
select customernumber,customername,city,state,country,creditlimit from customers
where country ="usa"
order by creditlimit desc;

#wasq to fetch customernumber,customername ,city,state,country,creditlimit from customers table only fetch the details 
#of a customer who not belongs to usa?
select customernumber,customername,city,state,country,creditlimit from customers
where country !="usa"
order by creditlimit desc;





#wasq to fetch employeenumber, empfullname, jobtitle, officecode from employee table 
#only fetch employees who belong to officecode =1?
select employeenumber,concat(firstname," ",lastname) as empfullname,jobtitle,officecode from employees
where officecode =1;





#wasq to fetch ordernumber, orderdate, shippeddate and status from orders 
#only fetch the order who placed after 2003?
select ordernumber,orderdate,shippeddate,status from orders
where orderdate >= "2004-01-01"; 


#wasq to fetch employeenumber,firstname, lastname,jobtitle, officecode from employees and only fetch the empoyee
# whose jobtitle sales representative?
select employeenumber,firstname,lastname,jobtitle,officecode from employees
where jobtitle ="sales rep";

#wasq to fetch ordernumber, productcode, and ordervalue from orderdetails and fetch the orders whose ordervalue is
#greater then 2500 and sort the data by ordervalue in desc order?
select ordernumber, productcode, quantityordered*priceeach as ordervalue from orderdetails
where quantityordered*priceeach > 2500
order by ordervalue desc;


#wasq to fetch productcode ,productname,productline,msrp,buyprice from products table and fetch the products who
#belong to productline classic cars and sort the data by msrp in desc?
select productcode,productname,productline,msrp,buyprice from products
where productline ="classic cars" 
order by msrp desc;




#wasq to fetch customer payment details who made payment before 2005 and sort the data by payment date firstin asc
#order and then by amount in desc order?
select * from payments 
where paymentdate <"2005-01-01"
order by paymentdate asc, amount desc;
#wasq to fetch customernumber,customername,creditlimit from customers table only fetch the customers whose
#creditlimit is less then or equal to 100k? 

select customernumber,customername,creditlimit from customers
where creditlimit <=100000;

#----------------------------WITH----------------------------

#---------where with 
#wasq to fetch employeenumber,empname, jobtitle, officecode from employee table snd only fetch the employees 
#who belomgs to office code 1 and have jobtitle sales representative?

select employeenumber,concat(firstname," ",lastname) as empname,jobtitle,officecode from employees 
where officecode =1 and jobtitle = "sales rep";

select employeenumber,concat(firstname," ",lastname) as empname,jobtitle,officecode from employees 
where officecode =1 or jobtitle = "sales rep";

#wasq to fetch customernumber,customername,city,state,country from customers only fetch the cutomers who belong to
#usa, france,japan?
select customernumber,customername,city,state,country from customers
where country="usa" or country= "france" or country ="japan";

#wasq to fetch ordernumber,orderdate ,status from orders table
#and only fetch the order placed in 2004?
select ordernumber,orderdate,status from orders
where orderdate >="2004-01-01" and orderdate <="2004-12-31";

#wasq to fetch customernumber, customername, city,state,country,creditlimit,from customers and only fetch the 
#customers who belong to usa,australia,germany and have creditlimit greater then or equal to 50000?
select customernumber,customername,city,state,country,creditlimit from customers
where(country= "usa" or country ="australia" or country ="germany")
and creditlimit >= 50000;


#wasq to fetch customernumber,checknumber,amount,paymentdate frpm payments table fetch the payment amount btw 5000
#1000?
select customernumber,checknumber,amount,paymentdate from payments
where amount <5000 and amount >1000;
#wasq to fetch customers details from customers table and fetch the customers who belongs to country except usa 
#and have creditlimit less then equal to 50000 and greater then equals to 100000?
select * from customers 
where country != "usa" and (creditlimit <=50000 or creditlimit >=100000);
#wasq to fetch ordernumber,productcode,ordervalue from orderdetails table and fetch the ordervalue 
#between 2000 and 3000?
select ordernumber,productcode,quantityordered*priceeach as ordervalue from orderdetails 
where quantityordered*priceeach >=2000 and quantityordered*priceeach<= 3000;
use dummy;

#----------------------------BETWEEN-----------------------------------

#where clause between
#syntax--- colname between low value and high values
#both low and hifg are inclusive


#wasq to fetch eemployenumber, empname, jobtitle,officecode from employees
#only fetch the employees who belong to officeode 2,3,4,5?
select employeenumber,concat(firstname," ",lastname) as empname, jobtitle,officecode from employees
where officecode between 2 and 5;
select employeenumber,concat(firstname," ",lastname) as empname, jobtitle,officecode from employees
where officecode not between 2 and 5;

#wasqq to fetch ordernumber, orderdate,shippeddate,status from orders table and
#fetch the order placed between 2003 and 2004?
select ordernumber,orderdate,shippeddate ,status from orders
where orderdate between "2003-01-01" and "2004-12-31";

#wasq to fetch ordernumber,productcode and ordervalue fromorderdetails table and 
#fetch the records whose ordervalue less then 2000 and greater then 3000?
select ordernumber ,productcode ,quantityordered*priceeach as ordervalue from orderdetails
where quantityordered * priceeach not between 2000 and 3000;


#--------------------------------IN/NOT IN------------------------------


#where clause operator ----IN/NOT IN
#wasq to fetch customernumber,customername.city,state,country from customers
#and only fetch records who belongs to usa,france, germany,australia ,japan?
select customernumber,customername,city,state,country from customers 
where country in ("usa","france","germany","australia","japan");

select customernumber,customername,city,state,country from customers 
where country not in ("usa","france","germany","australia","japan");


#wasq to fetch employee's details from employees table and 
#fetch the employee who belongs to officecode 2,4,5,7?
select * from employees where officecode in (2,4,5,7);
select * from employees where officecode not  in (2,4,5,7);

select * from products;
#wasq to fetch productline,productcode ,productname,msrp and buyprice from products table 
#only fetch the products from product table whose productline either classis cars or vintage cars and have buyprice greater 
#then equals to 30 and less then equals to 60
select productline,productcode,productname,msrp ,buyprice from products
where productline in ("classic cars","vintage cars") and buyprice between 30 and 60;


#----------------------IS/IS NOT ----------------------------------------

#where clause------Is/IS NOT
#wasq to fetch customernumber,customername,city,state,country from customers
#and only fetch the records whose state is null?

select customernumber,customername,city,state,country from customers
where state is null;
select customernumber,customername,city,state,country from customers
where state is not null;

#wasq to fetch employees's detail who doses not report to anyone?
select * from employees where reportsto is null;
select * from employees where reportsto is not null;


#wasq to fetch customername,who does not manage by any sales representative
select *from customers;
select customername from customers
where salesrepemployeenumber is null;



#----------------------LIKE OPERATOR------------------------------------------

#where ----------LIKE operator
#used for pattern matching
#% ---> N no. of characters
# _ ---> equivalent to a single character

#wasq to fetch customername from customers table only fetch the customer whose nAME	 starts with a and ends with .?
select customername from customers where customername like "a%.";

#wasq to fetch employeename from employees table whose lastname end with "son"?

select concat(firstname," ",lastname) as employeename from employees 
where lastname like "%son";


#wasq to fetch productname from products table whose productname contains "car" keyword in it?
select productname from products 
where productname like "%car%";

#wasq to fetch customername from customers table whose name starts with vowels?
select customername from customers 
where customername like "a%" or customername like "e%" or customername like "i%" or customername like "o%" or customername like  "u%";

#wasq to fetch customername from customers table where 2nd character is "i"?
select customername from customers 
where customername like "_i%";





#Distinct---------------------------------------------------------
#syntax
#select distinct columnname from tabename
#where search condition
#order by colname {asc/desc};

#order of execution--
#from---->where---------> select------------>distinct-----> order by


#wasq to fetch country from customers table?
select distinct country from customers;
select distinct country,state from customers;
select distinct country,state,city from customers;


#wasq to fetch distint status from orders table ?
select distinct status from orders;


#wasq to fetch distint productline from products table ?
select distinct productline from products;



#limit---(row count)
#select distinct columnist from tablename
#where search condition
#order by colname{asc/desc}
#limit rowcount offset [number];


#by default----0(means first record)
# order of execution
#from-------->where----->select----->distinct---->orderby---->limit

#wasq to fetch customernumber,customername,creditlimit from customers and fetch top 5 record?
select customernumber,customername,creditlimit from customers 
limit 5;

select customernumber,customername,creditlimit from customers 
limit 5 offset 0;

#wasq to fetch top 5 creditlimit customer from customers table and fetch customernumber,customername and creditlimit?
select customernumber,customername,creditlimit from customers 
order by creditlimit desc
limit 5 offset 0;


#wasq to fetchh 2nd creditlimit from customers and also fetch customernumber, customername and creditlimit?
select customernumber,customername,creditlimit from customers 
order by creditlimit desc
limit 1 offset 1;

#wasq to fetchh 2nd and 3rd creditlimit from customers and also fetch customernumber, customername and creditlimit?
select customernumber,customername,creditlimit from customers 
order by creditlimit desc
limit 2 offset 1;


#wasq to fetch 2nd and 3rd least amount paid customers from payments table ?fetch customernumber,paymentdate,amount?
select customernumber,paymentdate,amount from payments
order by amount asc
limit 2 offset 1;