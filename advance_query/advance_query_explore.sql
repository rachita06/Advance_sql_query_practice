--explore the table structure
describe sales_data;

--to check total records
select count(*)
from sales_data;

--view sample records
select * 
from sales_data 
limit 5;


--retrive all column
select * from sales_data;

--retive specific column--

select 
order_id,
order_date,
customer_name,
product_name,
total_amount
from sales_data;


--retrive only 10 records--
select * from sales_data
limit 10;

--used to retrive unique values from column
select distinct customer_country
from sales_data;

--to find unique product categort
select distinct product_category
from sales_data;

--distinct in multiple column
select distinct 
customer_country,
customer_city
from sales_data;

--check wether customer_id are repeated or not
select customer_id from sales_data;

--count unique values
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM sales_data;


select count(customer_id) AS total
from sales_data;


--where clause is used to filter individual row based on specified condition
select * from sales_data 
where order_status = 'complete';


--find customer belongs to nepal
select * from sales_data 
where customer_country = 'Poland';

--find product with price greater than 40
select 
product_name,
unit_price
from sales_data 
where unit_price > 40;


--to find pending order from Poland
select * from 
sales_data 
where order_status = 'pending'
and customer_country = 'Poland';

--OR AND, NOT sql query
select * from sales_data 
where 
(order_status = 'Pending'
OR order_status = 'Closed')
AND NOT customer_country = 'Poland';


----------ORDER BY --------------
select 
product_name,
unit_price
from sales_data
order by unit_price asc;

--sort products by price (highest to lowest)
select 
product_name,
unit_price
from sales_data
order by unit_price desc;


---sort customers alphabetically--

select 
customer_name,
customer_country
from sales_data 
order by customer_name asc;


-- view
-- saved in database
 create view customer_sales_view as 
 SELECT 
 customer_id,
 customer_name,
 customer_country,
 product_name,
 total_amount
 from sales_data;

select * from customer_sales_view;


-- CTE(common table expression
-- it do not save in database
WITH high_sales AS (
    SELECT *
    FROM sales_data
    WHERE total_amount > 1000
)
SELECT *
FROM high_sales;



select * from customer_sales_view
where customer_id = 2;


