--- subquery ----


select * from products;
select avg(product_price) from products;

-- main query

select * 
from 
-- sub query
(select product_id,
product_description,
product_price,
avg(product_price) over () avgprice
from products)as t
where product_price > avgprice;
-- find the average value
-- filter the customer data > avg value


-- this is not best practice
select *
from products 
where product_price > 124;

-- query should be dynamic (sub query inside where clause)
select * from products 
where product_price > (select avg(product_price) from products);

-- In operator is used to find common result from both table

select order_item_subtotal from order_items;
select * from order_items;


-- where exists
select c.customer_fname,
c.customer_lname
from customers c
where exists (
select o.order_customer_id 
from orders o
inner join order_items oi
on o.order_id = oi.order_item_order_id
where c.customer_id = o.order_customer_id
and oi.order_item_subtotal > 0);


-- where  not exists
select c.customer_fname,
c.customer_lname
from customers c
where not exists (
select o.order_customer_id 
from orders o
inner join order_items oi
on o.order_id = oi.order_item_order_id
where c.customer_id = o.order_customer_id
and oi.order_item_subtotal > 50);

-- rank the product based on their subtotal of order_items table
-- main query
SELECT 
*,
rank() over (order by subtotal desc) productRank
from

-- subquery
(
select 
order_item_product_id,
sum(order_item_subtotal) as subtotal
from order_items oi 
group by order_item_product_id) as t;

-- subquery inside select clause
-- main query
select 
product_id,
product_price,
-- subquery
(select count(*)
from products) as totalproducts
from products;


-- main query
select * 
from customers;

select customer_id,
count(*) totalorders
from customers 
group by customer_id;

-- show all customer details and find the total orders of each customers
- main query
select * 
from customers c
left join(

select order_customer_id,
count(*) totalorders

from orders
group by order_customer_id) o
on c.customer_id = o.order_customer_id;


-- subquery in where clause in operator

-- main query
select * 
from customers
where customer_id IN (select customer_id from 
customers 
where customer_city = 'Brownsville'

);

-- show the details of orders made by customers in Brownsville

select customer_id from customers 
where customer_city= 'Brownsville';

-- not came from city Brownsville
select * 
from customers
where customer_id NOT IN (select customer_id from 
customers 
where customer_city = 'Brownsville'
);

-- any operator
select p.product_id,
p.product_name,
p.product_price
from products p
where p.product_price > ANY
( select p2.product_price 
from products p2
where p2.product_category_id = 1
);

--show all customers andd find the total orders of each customers
select c.*,
(
select count(*)
from orders o
where o.order_customer_id = c.customer_id
)
as total_orders
from customers c;


-- exists
-- correlated subquery in where clause exists operator


-- main query
select * from orders o
where exists(
select 1 from customers c
where customer_city = 'Brownsville' 
and o.order_customer_id = c.customer_id
);



































