
-- view
-- saved in database
 create view customer_sales_view as 
 SELECT 
 customer_id,
 customer_name,
 customer_country,
 product_name,
 total_amount
 from sales_data;

select * from customer_sales_view;


-- CTE(common table expression
-- it do not save in database
WITH high_sales AS (
    SELECT *
    FROM sales_data
    WHERE total_amount > 1000
)
SELECT *
FROM high_sales;



select * from customer_sales_view
where customer_id = 2;


