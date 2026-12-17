#1. Fetch customerName and country from customers table sorted by
#customerName in ascending order.
use dummy;
select customername,country from customers
order by customername asc;

#2. Retrieve firstName and lastName from employees sorted by lastName in
#descending order.
select firstname,lastname from employees
order by lastname desc;

#3. Display productName and productLine from products sorted by
#productLine in ascending order.

select productname , productline from products
order by productline asc;

#4. Get city and phone from offices sorted by city alphabetically.
select city , phone from offices order by city asc;

#5. Fetch orderNumber and orderDate from orders sorted by orderDate in descending order.

select ordernumber,orderdate from orders order by orderdate desc;

#6. Retrieve productCode and quantityInStock from products sorted by quantityInStock in ascending order.
select productcode,quantityinstock from products order by quantityinstock asc;

#7. Fetch customerName, creditLimit from customers sorted by creditLimit in descending order.
select customername,creditlimit from customers order by creditlimit desc;

#8. Display firstName, jobTitle from employees sorted by jobTitle in ascending order.
select firstname,jobtitle from employees order by jobtitle asc;

#9. Retrieve orderNumber, status from orders sorted by status in descending order.
select ordernumber,status from orders order by status desc;

#10. Fetch productName, buyPrice from products sorted by productline in asc.
select productname,buyprice from products order by productline asc;

#11. Get customerName, state from customers sorted by state in ascending order.
select customername,state from customers order by state asc;

#13. Display city, country from offices sorted first by country ASC .
select city,country from offices order by country asc;

#14. Fetch customerName, state from customers where state may contain NULL values, and sort such that NULL
# values appear last.
select customername,state from customers order by state desc;

#15. Retrieve customerName, creditLimit from customers sorted by
#creditLimit, placing NULL values first.

select customername,creditlimit from customers order by creditlimit asc;

#16. Fetch firstName, lastName, and create an alias full_name (concatenate
#first and last name). Sort the result by officecode in asc

select firstname,lastname,concat(firstname, " ",lastname) as full_name from employees order by officecode asc;

#17. Wasq to fetch customernumber,contactfullname,city,state,country from
#customers and sort the record by contactfullname in alphabetical order?
select customernumber,concat(contactfirstname," ",contactlastname) as contactfullname,city,state,country from
customers order by contactfullname asc;

#18. Wasq to fetch customer payment details and sort the data by payment
#made most recent to least recent ?

select * from payments order by paymentdate desc;

#############_______________________________________________########################
#1. Display the customer number, customer name, and credit limit from the customers table. Sort the
#records by credit limit from highest to lowest.
use dummy;
select customernumber,customername,creditlimit from customers
order by creditlimit desc; 

#2. Display the product code, product name, and buy price from the products table. Sort the products by
#buy price from lowest to highest.
select productcode, productname,buyprice from products 
order by buyprice asc;

#3. Display the order number, order date, and status from the orders table. Sort the orders from the oldest
#order date to the newest.
select ordernumber,orderdate,status from orders 
order by orderdate asc;

#4. Display the employee number, first name, last name, and job title from the employees table. Sort the
#employees alphabetically by last name.
select employeenumber,firstname,lastname ,jobtitle from employees
order by lastname asc;

#5. Display the check number, payment date, and amount from the payments table. Sort the payments from
#the highest amount to the lowest amount.
select checknumber,paymentdate,amount from payments 
order by amount desc;

#6. Display the customer number, country, city, and customer name from the customers table. Sort the
#result first by country in ascending order and then by city in ascending order.
select customernumber,country,city,customername from customers
order by country asc, city asc;


#7. Display the product code, product name, product line, and buy price from the products table. Sort the
#result by product line alphabetically and, within each product line, show the most expensive products
#first based on buy price.
select productcode, productname,productline,buyprice from products
order by productline asc,buyprice desc;

#8. Display the order number, order date, status, and customer number from the orders table. Sort the
#result first by status alphabetically and then by order date from newest to oldest.
select ordernumber,orderdate,status,customernumber from orders
order by status asc,orderdate desc;

#9. Display the order number, product code, quantity ordered, and price each from the orderdetails table.
#Sort the result first by order number in ascending order and then by quantity ordered from highest to
#lowest.
select ordernumber,productcode,quantityordered ,priceeach from orderdetails
order by ordernumber asc,quantityordered desc;

#10. Display the employee number, last name, first name, and job title from the employees table. Sort the
#result first by job title alphabetically, then by last name, and finally by first name.
select employeenumber,lastname,firstname,jobtitle from employees 
order by jobtitle asc,lastname asc, firstname asc;

#11. Display customer name and credit limit from the customers table. Give the credit limit the alias
#`Maximum Credit` and sort the result using this alias from highest to lowest.
select customernumber,creditlimit as 'maximum credit' from customers 
order by creditlimit desc;

#12. Display product name, buy price, and MSRP from the products table. Give buy price the alias `Purchase
#Price` and sort the result using the alias from lowest to highest.
select productname,buyprice as 'purchase price',msrp from products
order by buyprice asc;

#13. Display order number, product code, quantity ordered, and price each from the orderdetails table.
#Give quantity ordered the alias `Ordered Quantity` and price each the alias `Unit Price`. Sort first by
#`Ordered Quantity` from highest to lowest and then by `Unit Price` from lowest to highest.
select ordernumber,productcode,quantityordered as 'ordered quantity',priceeach as 'unit price'
 from orderdetails
 order by quantityordered desc,priceeach asc;
 
 #14. Display customer name, country, and credit limit from the customers table. Use the aliases `Customer`,
#`Country`, and `Credit` respectively. Sort first by `Country` alphabetically and then by `Credit` from
# highest to lowest.
select customername as Customers,country as Country,creditlimit as Credit from customers 
order by Country asc, Credit desc;

#15. Display customer number, customer name, and sales representative employee number from the
#customers table. Sort the result by sales representative employee number in ascending order and observe
#how NULL values are positioned.
-- select customernumber, customername,salesrepemployeenumber from customers
-- order by salesrepemployeenumber asc;

#16. Display customer number, customer name, and sales representative employee number from the
#customers table. Sort the result by sales representative employee number in descending order and
#observe how NULL values are positioned.
select customernumber, customername,salesrepemployeenumber from customers
order by salesrepemployeenumber desc;

#17. Display order number, order date, shipped date, and status from the orders table. Sort the result by
#shipped date in ascending order and observe where the NULL shipped dates appear.
select ordernumber,orderdate,shippeddate ,status from orders 
order by shippeddate asc;

#18. Display order number, status, and comments from the orders table. Sort the result by comments in
#ascending order and observe the position of NULL values.
select ordernumber,status,comments from orders 
order by comments asc;

#19. Display country, city, credit limit, and customer name from the customers table. Sort the result first by
#country in ascending order, then by city in descending order, then by credit limit in descending order, and
#finally by customer name in ascending order.
select country,city,creditlimit,customername from customers
order by country asc, city desc, creditlimit desc, customername asc;

#20. Display product name, product line, quantity in stock, buy price, and MSRP from the products table.
#Use the aliases `Stock`, `Cost`, and `Retail Price` for the last three columns respectively. Sort first by
#product line ascending, then Stock descending, then Cost ascending, and finally Retail Price descending.
select productname,productline,quantityinstock as stock,buyprice as cost,msrp as retail_price
from products
order by productline asc, stock desc, cost asc,retail_price desc;

#21. Display order number, order date, and shipped date from the orders table. Write a query using only
#SELECT and ORDER BY that places orders with NULL shipped dates first, followed by shipped dates from
#oldest to newest.

select ordernumber,orderdate,shippeddate from orders
order by shippeddate asc;

#22. Display customer number, customer name, and sales representative employee number from the
#customers table. Write a query using only SELECT and ORDER BY that places customers with NULL sales
# employee numbers first, followed by the remaining customers in ascending employee-
#number order.
select customernumber,customername,salesrepemployeenumber from customers
order by salesrepemployeenumber asc;

#23. Display product name, buy price, and MSRP from the products table. Give buy price the alias `Cost` and
#MSRP the alias `MRP`. Sort the result first by `MRP` from highest to lowest and then by `Cost` from lowest
#to highest.
select productname,buyprice as cost,msrp as mrp from products
order by msrp desc, buyprice asc;




