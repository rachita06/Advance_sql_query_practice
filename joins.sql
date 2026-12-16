SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

--joins on sales_data
--first customer and employees


--here customer_id in both table are same so....
select * from customers as c
inner join orders as o
on o.customer_id = c.customer_id;

--selecting customer_name,customer_email,customer_country,order_date and order_id from table orders and customers ...
select customer_name, customer_email,customer_country,order_date,order_id
From customers as c
inner join orders as o
on o.customer_id = c.customer_id;

--inner join on products and order_items
select * from products as p
inner join order_items as oi
on p.product_id = oi.product_id;

--inner join on suppliers and products
select * from suppliers as s 
inner join products as p
on s.supplier_id = p.supplier_id;



--inner join on employees and orders
select * from employees as e
left join orders as o
on e.employee_id = o.employee_id;



--left join on products and order_items
select * from products as p
left join order_items as oi
on p.product_id = oi.product_id;

-- right join on tables products and suppliers

select * from products as p
right join suppliers as s
on p.supplier_id = s.supplier_id;












