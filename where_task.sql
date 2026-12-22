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


#6. Retrieve customers whose state is NULL and country is not
#&#39;USA&#39;.
select * from customers
where state is null and country !="USA";


#7. Find customers whose customerName ends with &#39;Inc&#39; and
#creditLimit is greater than 60000.
select * from customers
where customername like "%inc" and (creditlimit > 60000) ;


#8. Retrieve customers whose city starts with &#39;S&#39; and country is
#&#39;USA&#39; and creditLimit is less than 100000.
select * from customers
where city like "s%" and country = "usa" and creditlimit < 100000;


#9. Find customers whose country is not in (&#39;USA&#39;, &#39;Canada&#39;) and
#creditLimit is greater than 50000.
select * from customers
where country not in ("usa","canada") and creditlimit > 50000;


#10. Retrieve customers whose customerName contains &#39;Gift&#39;
#and country is in (&#39;USA&#39;, &#39;UK&#39;) and creditLimit is greater than 40000.
select * from customers 
where customername like "%gift%" and country in ("Usa","uk") and creditlimit > 40000;


#11. Find customers whose country is &#39;USA&#39; and creditLimit is
#either greater than 100000 or less than 30000.
select * from customers 
where country = "usa" and creditlimit not between 30000 and 100000;


#12. Retrieve customers whose customerName starts with &#39;A&#39;
#and ends with &#39;Co&#39; and creditLimit is greater than 50000.
select * from customers
where customername like "a%" and customername like "%co" and creditlimit >50000;


#13. Find customers whose city has &#39;a&#39; as the second character
#and creditLimit is greater than 40000.
select * from customers
where city like  "_a%" and (creditlimit >40000);


#14. Retrieve customers whose creditLimit is between 20000
#and 100000 and country is not &#39;USA&#39; and state is not NULL.
select * from customers
where creditlimit between 20000 and 100000 and country != "usa" and state is not null;


#15. Find customers whose customerName contains &#39;Store&#39; or
#creditLimit is between 70000 and 90000.
select * from customers
where customername like "%store" or (creditlimit between 70000 and 90000);

#16. Retrieve customers whose country is &#39;USA&#39; and state is
#either CA; or &#39;NY&#39; and creditLimit is greater than 100000 or less than 30000.
select * from customers 
where country = "USA" and state = "CA" or state ="NY" and (creditlimit not between 30000 and 100000);


#17. Find customers whose customerName contains &#39;Gift&#39; and
#country is in (&#39;USA&#39;, &#39;France&#39;, &#39;Germany&#39;) and creditLimit is not between 50000 and 120000.
select * from customers
where customername like "%gift%" and country in ("USA","FRanCE","germany") and creditlimit not between 50000 and 120000;

#18. Retrieve customers whose state is NULL and country is
#not in (&#39;France&#39;, &#39;Germany&#39;) and creditLimit is greater than 60000.

select * from customers
where state is null and country not in ("france","germany") and creditlimit > 60000;

#19. Find customers whose country is &#39;USA&#39; and state is &#39;CA&#39; or
#country is &#39;France&#39; and creditLimit is greater than 100000.
select * from customers
where country = "usa" and state = "ca" or country = "france" and creditlimit >100000;