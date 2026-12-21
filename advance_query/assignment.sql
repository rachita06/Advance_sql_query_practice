. Best seller in each category 
For each product category, find the product with the highest total quantity sold in Completed orders. If two products tie, show both.
Columns: product_category, product_name, total_qty
Sort: product_category A-Z



use Zakipoint_db;

describe products;

describe orders;
describe order_items;

select  DISTINCT order_status from orders;

-- it shows which product was sold and haw many unit were soldin each completed orders.
select 
products.product_category,
products.product_name,
order_items.quantity,
orders.order_status
from products 
 inner join order_items 
on products.product_id = order_items.product_id 
 inner join orders 
on order_items.order_id = orders.order_id 

where orders.order_status = 'Completed';



-- to find product_category, product_name and total_quantity from prducts by joining products,order_items,orders
-- only completed
-- group by prodcut_category, product_name
select 
products.product_category,
products.product_name,
sum(order_items.quantity) as total_quantity
from products 
 inner join order_items 
on products.product_id = order_items.product_id 
 inner join orders 
on order_items.order_id = orders.order_id 

where orders.order_status = 'Completed'

group by products.product_category,
products.product_name; 


-- 
select distinct product_category from products;



-- by using CTE to calculate the best-selling product in each category
with best_seller_each_category_ranks AS (
select 
products.product_category,
products.product_name,
sum(order_items.quantity) as total_quantity,
rank() over(
partition by product_category order by sum(order_items.quantity) DESC) as rnk
from products 
 inner join order_items 
on products.product_id = order_items.product_id 
 inner join orders 
on order_items.order_id = orders.order_id 

where orders.order_status = 'Completed'

group by products.product_category,
products.product_name
)
select product_category,
product_name,
total_quantity as total_quantity,
rnk
from best_seller_each_category_ranks
where rnk =1
 -- sorting product categories in ascending alphabetical
order by product_category ASC;




-- test
select product_category,product_name  from products;




 



