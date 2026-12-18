#1. Find customers whose customerName starts with "A"; and
#creditLimit is greater than 50000.
use dummy;
select customername from customers
where customername like "a%" and creditlimit > 50000;


#2. Retrieve customers whose country is &#39;USA&#39; and state is &#39;CA&#39; and
#creditLimit is greater than 70000.
