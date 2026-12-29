#wasq to fetch customernumber,customername,and the amount paid only fetch the records where amount 
#is greater then 5k sort the record by payment date from most recent to least recent?
use dummy;
select c.customernumber,customername,amount from customers c
inner join payments p on 
c.customernumber = p.customernumber 
where amount > 5000
order by paymentdate desc;

#wasq to fetch customername who have placed any order?
select distinct customername from customers c inner join orders o on
c.customernumber = o.customernumber;


#wasq to fetch customername,ordernumber, only fetch customer's either who placed any order
#or not?
select customername,ordernumber from customers c left join orders o
on c.customernumber = o.customernumber order by ordernumber asc;

#wasq to fetch customername who have not placed any order?
select customername,ordernumber from customers c left join orders o 
on c.customernumber = o.customernumber where o.customernumber is null;



#wasq to fetch ordernumber,orderdate,ordervalue only fetch the orders

select o.ordernumber,orderdate,quantityordered*priceeach as ordervalue from orders o 
inner join orderdetails od on
o.ordernumber= od.ordernumber where quantityOrdered*priceeach between 2000 and 3000;

select productname from products p left join orderdetails o on
p.productcode = o.productcode where o.productcode is null;

use dummy;

select concat(firstname," ",lastname) as employeename , customername from employees e
left join customers c on e.employeenumber = c.salesrepemployeenumber ;

select concat(firstname," ",lastname) as employeename , customername from employees e
left join customers c on e.employeenumber = c.salesrepemployeenumber where c.salesrepemployeenumber is null ;

#WASQ to fetch employee fullname,customername(only fetch the employees ,customers who lives in the same city)

select customername,concat(firstname," ",lastname) as fullname from customers c inner join employees e 
on c.salesrepemployeenumber =e.employeenumber inner join offices o 
on e.officecode = o.officecode where c.city =o.city;

 #_________________JOINS QUESTIONS_____________________________
 # 1.wasq to fetch customernumber, creditlimit , ordernumber ,orderdate from customers?
#(fetch record either who have placed order or not ).
select c.customernumber,creditlimit,ordernumber,orderdate from customers c left join orders o on
c.customernumber = o.customernumber ;


## 2.wasq to fetch customername and their ordervalue (fetch records of a customer who have placed
#any order)?
select c.customernumber ,quantityordered*priceeach as ordervalue from customers c
inner join orders o on c.customernumber = o.customernumber inner join orderdetails od
on o.ordernumber = od.ordernumber;
#2996

### 3.Wasq to fetch customernumber , customername, city,state,country,paymentdate and amount?
#(customer who made payment)
select p.customernumber,customername,city,state,country,paymentdate,amount from customers c
inner join payments p on c.customernumber =p.customernumber;
#273

# 4.wasq to fetch employeenumber, employeename and their ordervalue (only fetch common
#records between tables )?
select employeenumber,concat(firstname," ",lastname) as employeename ,quantityordered*priceeach as ordervalue
from employees e inner join customers c on e.employeenumber = c.salesrepemployeenumber inner join orders o
on c.customernumber = o.customernumber inner join orderdetails od on o.ordernumber = od.ordernumber;
#2996


## 5.wasq to fetch productline ,productname ,orderdate and ordervalue ?(fetch the records of a
#product #that have been sold)?
select productline,productname,orderdate, quantityordered*priceeach as ordervalue from products p inner join
orderdetails od on p.productcode = od.productcode inner join orders o on  o.ordernumber = od.ordernumber;
#2996

### 6. wasq to fetch customers who have sales representative but never placed any order?
##(fetch employeename, customername only)
select customername,concat(firstname," ",lastname) as employeename from customers c inner join employees e 
on c.salesrepemployeenumber = e.employeenumber left join orders o on c.customernumber = o.customernumber 
where o.customernumber is null;

#2
#2996
#0
## 7wasq to fetch employeename and ordervalue ? (only fetch the employee who
#managed any customer)
select concat(firstname," ",lastname) as employeename,quantityordered*priceeach as ordervalue from 
employees inner join customers c 












