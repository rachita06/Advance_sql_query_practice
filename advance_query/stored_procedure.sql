use itversity_retail_db;

-- deleting existing stored procedure
drop  procedure if exists spcustomers;
drop procedure if exists  spproducts;


-- creating storedprocedure on table customer
create procedure spcustomers()
BEGIN 
	select * from customers;
END;

-- verifying procedure are created or not
show create procedure GetEmployees;

-- verifying how many procedure are alredy exist;
show procedure status
where db = 'itversity_retail_db';

-- creating procedure on table products
create procedure spproducts()
BEGIN 
	select * from products;
END;

-- execute
CALL spproducts();

-- creating sp name  as spproductsasc
create procedure spproductsasc()
BEGIN 
	select *
	from products 
	order by product_price asc;
END;

-- desplaying product in ascending order
CALL  spproductsasc();

-- creating sp name  as spproducts desc
create procedure spproductsdesc()
BEGIN 
	select *
	from products 
	order by product_price desc;
END;

-- desplaying product in descending order

CALL  spproductsdesc();

-- creating spgetcustomerid to find employee by id
create procedure spgetcustomerid(
IN c_id INT
)
BEGIN 
	select * from customers 
	where customer_id = c_id;
END;


-- execute
CALL spgetcustomerid(1);

call spgetcustomerid(3);

CALL spgetcustomerid(1);

CALL spgetcustomerid(2);

CALL spgetcustomerid(3);

CALL spgetcustomerid(4);

CALL spgetcustomerid(5);


drop procedure  if exists spcustomerhaving;

select * from products;

-- creating stored procedure on table products

-- dispaly distinct category id

create procedure spproductcategory()
BEGIN 
	select Distinct product_category_id
	from products;
END;


-- EXECUTE 
call spproductcategory();

select product_price from products;
-- stored procedure with multiple paramaters
create procedure spproductprice(
IN min_price DECIMAL(10,2),
IN max_price DECIMAL(10,2)


)
BEGIN 
	select *
	from products 
	where product_price BETWEEN 
	min_price AND max_price;
END;

-- execute
CALL spproductprice(28,90);

-- stored procedure with like operator

select customer_fname from customers;

create procedure spcustomername(
IN c_name VARCHAR(50)
)
BEGIN 
	select * from customers 
	where customer_fname LIKE
	CONCAT(C_name,'%');
END;

CALL spcustomername('R');



-- stored procedure with count
create procedure spproductcount()
BEGIN 
	select count(*) AS 
total_products
	from products;
END;

show procedure status
where db = 'itversity_retail_db';

-- to execute procedure
CALL spproductcount();

--- maximum oroduct price

CREATE PROCEDURE spMaxPrice()
BEGIN
    SELECT MAX(product_price) AS maximum_price
    FROM products;
END;
--execute
CALL spMaxPrice();

-- find minimum product price
CREATE PROCEDURE spMinPrice()
BEGIN
    SELECT MIN(product_price) AS minimum_price
    FROM products;
END;

CALL spMinPrice();

--find average product price
CREATE PROCEDURE spAvgPrice()
BEGIN
    SELECT AVG(product_price) AS average_price
    FROM products;
END;

CALL spAvgPrice();






