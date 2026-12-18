
use itversity_retail_db;

-- before indexing 

select * from customers;
-- 12435 row(s) fetched - 0.023s (0.014s fetch), 

-- check whether index exist or not
SHOW INDEX FROM customers;


-- before indexing
explain
select * 
from customers;
-- 1 row(s) fetched - 0.001s,


-- before indexing
EXPLAIN
SELECT customer_email,
customer_id
from customers 
where customer_id = 101;	
-- 1 row(s) fetched - 0.002s


select count(*)
from customers;
-- 1 row(s) fetched - 0.014s

-- now after indexing -----
-- creating single column index
create index idx_itversity_customer_id
on customers(customer_id);
-- here i created an index
-- now
EXPLAIN
SELECT customer_email,
customer_id
from customers 
where customer_id = 101;
-- 1 row(s) fetched - 0.001s, 
--  id-1  select_type-SIMPLE	table- customers		type-const	possible_keys-PRIMARY,idx_itversity_customer_id	 key-PRIMARY	key-length -4	ref-const	rows-1	filtered-100.0	
-- 1 row(s) fetched - 0.002s

  
-- again
select count(*)
from customers;
1 row(s) fetched - 0.004s, --  see the difference before indexing it took 0.014s and after indexing it took 0.001s

-- to check whether customer_id is primary key or not
-- if so then mysql already created index in customer_id
SHOW CREATE TABLE customers;




SHOW INDEX FROM customers;

-- removing redundant index
drop index idx_itversity_customer_id
ON customers;

SHOW INDEX FROM customers;

select customer_email 
from customers;

-- before indexing
explain
select customer_id,
customer_email
from customers 
where customer_email = 'xxxxxxxxx';
1 row(s) fetched - 0.002s,
-- type-> ALL
-- possible_key- NULL
-- key-> NULL 
-- row -> 12491
-- extra -> using where


-- after indexing 
create index idx_customer_email
on customers(customer_email);

show index from customers;

-- now
explain 
select customer_id, customer_email
from customers 
where customer_email = 'xxxxxxxxx';
1 row(s) fetched - 0.001s,

-- deleting  an index
drop index idx_customer_email
ON customers;


select customer_id, customer_fname, customer_city
from customers;

-- before indexing ---------------
explain 
select customer_id, customer_fname, customer_city
from customers 
where customer_city = 'Caguas';
-- 1 row(s) fetched - 0.001s, 
-- type-> ALL
-- possible_keys ->NulL
-- row 12,491


-- after indexing -----------------
create index idx_customer_city
ON customers(customer_city);

-- validate whether idx_customer_city created or not
show index from customers;


explain 
select customer_id, customer_fname, customer_city
from customers 
where customer_city = 'Caguas';
-- output
--key-> idx_customer_city
-- rows-> 4584
-- select_ type-> simple

-- 1 row(s) fetched - 0.001s




