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

