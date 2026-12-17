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


-- lag 
select *, lag(product_price) over (order by product_price desc) as prev_product_price
from products;

-- lead(opposite of lag)

select *, lead(product_price) over (order by product_price desc)
as next_product_price
from products;









