#wasq to fetch customernumber,customername,and the amount paid only fetch the records where amount 
#is greater then 5k sort the record by payment date from most recent to least recent?
use dummy;
select c.customernumber,customername,amount from customers c
inner join payments p on 
c.customernumber = p.customernumber 
where amount > 5000
order by paymentdate desc;