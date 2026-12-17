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








































	
	
	
