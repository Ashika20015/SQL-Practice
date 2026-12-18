#1. Find customers whose customerName starts with "A"; and
#creditLimit is greater than 50000.
use dummy;
select * from customers
where customername like "a%" and creditlimit > 50000;


#2. Retrieve customers whose country is "USA"; and state is "CA"; and
#creditLimit is greater than 70000.
select * from customers
where country ="USA" and state ="CA "  and creditlimit > 70000;

#3. Find customers whose customerName contains "Co"; and
#creditLimit is between 50000 and 120000.
select * from customers
where creditlimit between 50000 and 120000 and customername like "%co%" ;

#4. Retrieve customers whose country is either &#39;USA&#39; or &#39;France&#39;?
select * from customers
where country = "USA" or country ="France";


#5. Find customers whose creditLimit is not between 30000 and
#90000 and country is &#39;Germany&#39;.
select * from customers
where creditlimit not between 30000 and 90000 and country ="Germany";