SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

-- before indexing
select * from sales_data;
 -- 200 row(s) fetched - 0.016s (0.002s fetch)

-- checking whether indexes already exist
show INDEX FROM sales_data;


-- EXPLAIN tells how mysql plan to execute a query
EXPLAIN
SELECT order_id,
customer_id
from sales_data 
where customer_id = 101;


-- create an index customer_id(single column index)
CREATE INDEX idx_sales_customer_id
ON sales_data(customer_id);

DROP INDEX idx_sales_customer_id
ON sales_data;


-- again executing same query
EXPLAIN
SELECT order_id,
customer_id
from sales_data 
where customer_id = 101;

-- 1 row(s) fetched - 0.001s, on 2026-12-16 at 23:28:41


SHOW INDEX FROM sales_data;

-- ccomposite index one index having multiple column
CREATE INDEX idx_customer_status
ON sales_data(customer_id, order_status(20));


SHOW INDEX FROM sales_data;

EXPLAIN
SELECT order_id,
customer_id
from sales_data 
where customer_id = 101
AND order_status = 'Completed';



-- before indexing
select * 
from sales_data 
where order_status = 'Completed';
-- 200 row(s) fetched - 0.015s (0.001s fetch)

explain
select * 
from sales_data 
where order_status = 'Completed';
 -- 1 row(s) fetched - 0.002s,

 
--to find total row unique_customer and unique_status
SELECT 
count(*) as total_rows,
count(distinct customer_id) as unique_customers,
count(distinct order_status) as unique_status
from sales_data;


-- to see how many index are there
SHOW INDEX FROM sales_data;

-- creating an index of  column product_id
CREATE INDEX idx_sales_product_id
ON sales_data(product_id);

-- test
explain
select * 
from sales_data 
where product_id = 10;

-- creating composite index customer_id, order_date
CREATE INDEX idx_customer_date
ON sales_data(customer_id, order_date(10));


-- test
explain 
select *
from sales_data
where customer_id = 101
and order_date = '2026-01-15';
 -- 1 row(s) fetched - 0.001s, 



