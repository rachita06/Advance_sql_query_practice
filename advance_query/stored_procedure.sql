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


















