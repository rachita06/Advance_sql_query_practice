using itversity_retail_db;

select * from categories;

select * from customers;

select * from departments;
select * from order_items;


select * from orders;
select * from products;

describe order_items;

-- row number -----

SELECT
    *,
    ROW_NUMBER() OVER (
        ORDER BY order_item_product_price desc
    ) AS row_num

FROM order_items;

describe order_items;


-- partition ---

select *, row_number() over (
partition by product_name order
by product_price desc) as rnp
from products;

-- select the department salary whose salary is high
select * from 
(
select 
*,
row_number() over(
partition by product_name
order by product_price desc
) as rnp
from products
) as temps
where rnp = 1;



-- rank --------
select *, rank() over (partition by product_name order by product_price desc) as rank_no
from products;


-- dense rank (unique rank)
select *, dense_rank() over(partition by product_name order by product_price desc) as dense_rank_no
from products;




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
-- where as in dense rank() not skipped,the numbers will be in sequence



-- lag 
select *, lag(product_price) over (order by product_price desc) as prev_product_price
from products;

-- lead(opposite of lag)

select *, lead(product_price) over (order by product_price desc)
as next_product_price
from products;









