##agreggate function
#That perform calculation on a set of rows or we can say that set of data values and return a 
#summarize row/value (single output).


#Group by-----group by is a clause that combines rows that have identical / same values in a 
#specific column into a summarize row. It is mostly used with aggregate functions like sum,
#max,min,average,count.


##syntax;
#select columnlist from tablename
#where search condititon
#group by columnname
#order by columnname {asc/desc}
#limit;


#order of execution---------
##from--->where----->group by--->select--->distinct---->order by---->limit

##Exception in mysql
#column aliasing work in group by clause


##Basic Group by
select status from orders;
select distinct status from orders;
select status from orders group by status;


#Group By with aggregate funtions
##wasq to fetch status and their statuscount from orders table?

select status,count(status) as statuscount from orders 
group by status;


#WASQ to fetch country and their coustomercount from customers
select country,count(customernumber) as customercount from customers
group by country;

#wasq to fetch productcount of each productline?
select productline,count(productcode) as productcount from products 
group by productline;


#wasq to fetch totalordervalue of each productline?

#wasq to fetch customer and their ordercount?

#wasq to fetch employeename and their customercount?


















#multiple aggregated column with single non aggregated column

#wasq to fetch totalquantityordered and totalordervalue from each productline?
use dummy;

select productline,sum(quantityordered) as tqo,sum(quantityordered*priceeach) as tov
from products inner join orderdetails using(productcode)
group by productline;


#wasq to fetch ordercount and totalordervalue of each customer?
select customername,count(distinct ordernumber) as ordercount,
sum(quantityordered*priceeach) as tov from customers inner join
orders using(customernumber) inner join orderdetails using(ordernumber)
group by customername;


#wasq to fetch totalordervalue of each productline of each orderyear?
select productline,year(orderdate) as orderyear , sum(quantityordered*priceeach) as tov
from products inner join orderdetails using(productcode) inner join orders using(ordernumber)
group by productline,orderyear;


#wasq to fetch totalquantityorderd ,totalordervalue of each customer of each orderyear?
select customernumber, year(orderdate) as orderyear,sum(quantityordered) as tqo,
sum(quantityordered*priceeach) as tov from customers inner join orders
using(customernumber) inner join orderdetails using(ordernumber) 
group by customernumber,orderyear;



#wasq to fetch avg amount paid by custoomers in each paymentyear?
select customername,year(paymentdate) as paymentyear, avg(amount) as avg_amount 
from customers inner join payments using(customernumber) 
group by customername,paymentyear;


#wasq to fetch customercount,totalordervalue,of each employeename?(only fetch the employee 
#who have managed any customer)
select concat(firstname," ",lastname) as employeename ,count(distinct customernumber) 
as customercount, sum(quantityordered*priceeach) as tov from employees inner join
customers on employeenumber =salesrepemployeenumber inner join orders using(customernumber)
inner join orderdetails using(ordernumber) group by employeename;