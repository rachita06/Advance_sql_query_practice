SELECT row_id, order_id, order_date, customer_id, customer_name, customer_email, customer_phone, customer_city, customer_state, customer_country, product_id, product_name, product_category, unit_price, supplier_id, supplier_name, supplier_country, employee_id, employee_name, employee_dept, quantity, discount_pct, total_amount, payment_method, order_status, shipping_date
FROM Zakipoint_db.sales_data;

-- joins on sales_data
-- first customer and employees


-- here customer_id in both table are same so....
select * from customers as c
inner join orders as o
on o.customer_id = c.customer_id;

-- selecting customer_name,customer_email,customer_country,order_date and order_id from table orders and customers ...
select customer_name, customer_email,customer_country,order_date,order_id
From customers as c
inner join orders as o
on o.customer_id = c.customer_id;

-- inner join on products and order_items
select * from products as p
inner join order_items as oi
on p.product_id = oi.product_id;

-- inner join on suppliers and products
select * from suppliers as s 
inner join products as p
on s.supplier_id = p.supplier_id;



-- inner join on employees and orders
select * from employees as e
left join orders as o
on e.employee_id = o.employee_id;


-- left join on products and order_items
select * from products as p
left join order_items as oi
on p.product_id = oi.product_id;

-- right join on tables products and suppliers

select * from products as p
right join suppliers as s
on p.supplier_id = s.supplier_id;

-- right anti join
select oi.*
from products p
right join order_items oi
on p.product_id = oi.product_id 
where p.product_id is null;



-- left anti join

select oi.*
from products p
left join order_items oi
on p.product_id = oi.product_id 
where p.product_id is  NOT null;

-- self join
select 
s1.supplier_id,
s2.supplier_id
from suppliers as s1
inner join suppliers as s2
on s1.supplier_id = s2.supplier_id;



-- cross join
select product_name,
product_category,
unit_price,
total_amount
from products as p
cross join order_items as oi
on oi.product_id = p.product_id;

-- 3 table joining customer, order, order_items
select customer_name,
customer_country,
order_date,
order_status,
total_amount,
shipping_date
from orders as o 
inner join customers as c
on o.customer_id = c.customer_id 
inner join order_items as oi 
on o.order_id = oi.order_id;

-- retriving specific data from customers,orders,order_items and employee
select customer_name,
customer_country,
order_date,
order_status,
total_amount,
shipping_date,
employee_name,
employee_dept
from orders as o 
inner join customers as c
on o.customer_id = c.customer_id 
inner join order_items as oi 
on o.order_id = oi.order_id
inner join employees as e
on e.employee_id = o.employee_id 
where order_status in('Pending','Returned')
order by total_amount desc
limit 10;


-- order_date

select customer_name,
customer_country,
order_date,
order_status,
total_amount,
shipping_date,
employee_name,
employee_dept
from orders as o 
inner join customers as c
on o.customer_id = c.customer_id 
inner join order_items as oi 
on o.order_id = oi.order_id
inner join employees as e
on e.employee_id = o.employee_id 
where order_date between '2023-01-14' and '2023-12-21'
order by total_amount desc
limit 10;

-- if i want customer who spend more than 10,000
SELECT 
c.customer_name,
c.customer_country,
count(distinct o.order_id) as total_orders,
sum(oi.total_amount) as total_spent
from orders as o
inner join customers as c
on o.customer_id = c.customer_id

inner join order_items as  oi 
on o.order_id = oi.order_id

inner join employees as e
on e.employee_id = o.employee_id

where o.order_date BETWEEN '2023-01-14' and '2023-12-21'
group by 
c.customer_name,
c.customer_country
having sum(oi.total_amount) > 10000

order by total_spent desc
limit 10;
























