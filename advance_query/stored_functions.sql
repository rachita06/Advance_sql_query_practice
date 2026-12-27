--- stored function ---
use itversity_retail_db;


-- view available function --
show function status;

-- here first i write normal sql query
-- before creating a function

-- this calculate the total amount for orderID2
select 
order_item_order_id,
sum(order_item_subtotal) as total_amount
from order_items 
where order_item_order_id = 2
group by order_item_order_id;

DROP function get_order_total;
-- now converting this into logical a stored function
CREATE  FUNCTION get_order_total(
p_order_id INT
)

RETURNS DECIMAL(12,2)
NOT DETERMINISTIC
READS SQL DATA
BEGIN
	DECLARE total_amount DECIMAL(12,2);
SELECT COALESCE(SUM(order_item_subtotal), 0)
INTO total_amount
from order_items 
WHERE order_item_order_id = p_order_id;
RETURN total_amount;
END;


-- check strored function get_order_total
show create function get_order_total;

--execute function
SELECT get_order_total(2) AS total_amount;

-- expected result verify
SELECT SUM(order_item_subtotal) AS total_amount
FROM order_items
WHERE order_item_order_id = 2;


-- when we give customer_id it return the full name of customer

CREATE FUNCTION  get_customer_fullname(p_customer_id INT)
RETURNS VARCHAR(100)
READS SQL DATA
BEGIN 
	DECLARE v_fullname VARCHAR(100);
select CONCAT(customer_fname, '', customer_lname)
INTO v_fullname
from customers 
where customer_id = p_customer_id;
RETURN v_fullname;
END;

-- execute this
select get_customer_fullname(1) as customer_name;

select get_customer_fullname(2) as customer_name;

select get_customer_fullname(3) as customer_name;


-- when we provide product_id then this function return the price of product

create function get_product_price(p_product_id INT)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN 
	DECLARE v_price DECIMAL(10,2);
	select product_price
	INTO v_price
	FROM products 
	WHERE product_id = p_product_id;
RETURN v_price;
END;


-- for get_product_price
show function status
where DB = DATABASE()
AND Name = 'get_product_price';


-- execute -----
select get_product_price(1) as product_price;

select get_product_price(2) as product_price;
select get_product_price(3) as product_price;

select get_product_price(4) as product_price;




-- for get_order_total
show function status
where DB = DATABASE()
AND Name = 'get_order_total';

-- to see complete defination of this function
SHOW CREATE FUNCTION get_order_total;



-- it takes 1 customer_id as input and return how many order that customer have

create function get_customer_order_count(p_customer_id INT)
RETURNS INT
READS SQL DATA
BEGIN 
	DECLARE v_order_count INT DEFAULT 0;
select count(order_id)
INTO v_order_count
FROM orders 
WHERE order_customer_id = p_customer_id;
RETURN v_order_count;
END;


--function execution

select get_customer_order_count(1) AS total_orders;
-- 1--

select get_customer_order_count(2) AS total_orders;
-- 4--
select get_customer_order_count(3) AS total_orders;
-- 7 --

select get_customer_order_count(4) AS total_orders;
-- 6 --

-- from customer_id we can find either costumer has placed order or not
CREATE FUNCTION  check_customer_order_status(p_customer_id INT)
RETURNS VARCHAR(30)
READS SQL DATA
BEGIN 
	DECLARE v_order_count INT DEFAULT 0;

SELECT  COUNT(order_id)
INTO v_order_count
from orders 
where order_customer_id = p_customer_id;

IF v_order_count > 0 THEN
RETURN 'customer has orders';
ELSE
RETURN 'No Orders';
END IF;
	
END;

-- to execute this query
select check_customer_order_status(1);

select check_customer_order_status(2);

select check_customer_order_status(3);

select check_customer_order_status(10);




--- CTAs
create table order_count_by_status
as
select order_status, count(*) as order_count
from orders
group by 1;

select * from order_count_by_status;


-- this is how we can able to use CTAs to create table based on query result
create table order_stg
as
select * from orders where false;

select * from order_stg;



-- CTAs table by joining orders and order_items
-- 
create table daily_revenue
as
select o.order_date,
round(sum(oi.order_item_subtotal),2) as order_revenue
from orders as o
join order_items as oi
on o.order_id = oi.order_item_order_id
where o.order_status in ('COMPLETE', "CLOSED")
group by 1;

-- to confirm
select * from daily_revenue
order by order_date;



create table daily_product_revenue
as
select o.order_date,
oi.order_item_product_id,
round(sum(oi.order_item_subtotal),2) as order_revenue
from orders as o
join order_items as oi
on o.order_id = oi.order_item_order_id
where o.order_status in ('COMPLETE', "CLOSED")
group by 1,2;

-- confirm
select * from daily_product_revenue
order by 1 , 3 desc;


select * from daily_revenue 
order by 1;


-- over()
-- partition by

select DATE_FORMAT(dr.order_date,'%y-%m')as order_month,
dr.order_date,
dr.order_revenue,
sum(dr.order_revenue) over(partition by DATE_FORMAT(dr.order_date, '%Y-%m')
) as monthly_order_revenue
from daily_revenue as dr
order by 2;


-- ranking
using table of daily_product_revenue CTAs by which was create by joining order_items and orders

select count(*) from daily_product_revenue;

select * from daily_product_revenue
order by order_date, order_revenue desc;

-- rank() over()
-- dense_rank() over()
-- global ranking rank() over(order by col1 desc)
-- Ranking based on key or partition key 
-- rank() over(partition by col2  order by col1 desc)


-- global ranking
select order_date,
order_item_product_id,
order_revenue,
rank() over (order by order_revenue desc) as rnk,
dense_rank() over (order by order_revenue desc) as drnk
from daily_product_revenue 
where order_date ='2014-01-01 00:00:00.0'
order by order_revenue DESC;


-- ranking based on key or partition key
-- rank() over (partition by clo2 order by clo1 desc)
select order_date,
order_item_product_id,
order_revenue,
rank() over (
partition by order_date 
order by order_revenue desc) as rnk,
dense_rank() over (partition by order_date
order by order_revenue desc) as drnk
from daily_product_revenue 
where DATE_FORMAT(order_date, '%Y-%m') = '2014-01'
order by order_date,order_revenue DESC;


-- how to filter the data based on rank
-- order of execution:

-- 1  from
-- 2  where
-- 3  select
-- 4  order by



-- rules and restriction to filter  data based on ranks
-- where clause execute before select and defined as part of select will notbe availabe as part of where clause
*// -- we cannot use ranking function as part of where clause

-- problems
select order_date,
order_item_product_id,
order_revenue,
rank() over (order by order_revenue desc) as rnk,
dense_rank() over (order by order_revenue desc) as drnk
from daily_product_revenue 
where order_date ='2014-01-01 00:00:00.0'
and rnk <= 5
order by order_revenue DESC;
*//


-- how to solve this problems
-- filtering  based on global rank using nested queries and CTEs in sql

-- nested queries
select * from(
select order_date,
order_item_product_id,
order_revenue,
rank() over (order by order_revenue desc) as rnk,
dense_rank() over (order by order_revenue desc) as drnk
from daily_product_revenue 
where order_date ='2014-01-01 00:00:00.0')as q
where drnk<=5;

-- or we can also use CTEs (common table expression)
with daily_product_revenue_ranks as(
select order_date,
order_item_product_id,
order_revenue,
rank() over (order by order_revenue desc) as rnk,
dense_rank() over (order by order_revenue desc) as drnk
from daily_product_revenue 
where order_date ='2014-01-01 00:00:00.0'
)
select * from  daily_product_revenue_ranks 
where drnk <=5 
order by order_revenue desc;


-- filtering based on ranks per partition using nested queries asd CTEs in sql

select * from(
select order_date,
order_item_product_id,
order_revenue,
rank() over (
partition by order_date 
order by order_revenue desc) as rnk,
dense_rank() over (partition by order_date
order by order_revenue desc) as drnk
from daily_product_revenue 
where DATE_FORMAT(order_date, '%Y-%m') = '2014-01'
) as q
where drnk <=5 
order by order_date, order_revenue desc;


-- cte 
with daily_product_revenue_ranks AS (
select order_date,
order_item_product_id,
order_revenue,
rank() over (
partition by order_date 
order by order_revenue desc) as rnk,
dense_rank() over (partition by order_date
order by order_revenue desc) as drnk
from daily_product_revenue 
where DATE_FORMAT(order_date, '%Y-%m') = '2014-01'
)select * from daily_product_revenue_ranks
where drnk<=5
order by order_date, order_revenue DESC;



-- create students table with data for ranking using sql
-- to find the major difference betwwen rank() and dense rank()

create table student_scores(
student_id INT PRIMARY KEY,
student_score INT
);
insert into student_scores values
(1,980),
(2,960),
(3,960),
(4,990),
(5,920),
(6,960),
(7,980),
(8,960),
(9,940),
(10,940);

select * from student_scores
order by student_score DESC;


select student_id,
student_score,
rank() over(order by student_score desc) as student_rank,
dense_rank() over(order by student_score desc) as student_dense_rank
from student_scores
order by student_score desc;


-- from output
-- in rank() if there is one duplicate , one number is skipped
-- where as in dense rank() not skipped





















	
	
	
