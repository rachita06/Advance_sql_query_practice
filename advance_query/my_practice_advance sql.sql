select * from orders;

select * from categories;

select * from departments;

select * from order_items;
Describe itversity_retail_db;

SELECT * FROM INFORMATION_SCHEMA.TABLES

CREATE INDEX IX_categories
ON categories(category_id,category_department_id,category_name);

--syntax for seeing the index: show index from TABLE_NAME
--EXAMPLE

--show indexes from categories
SHOW INDEX FROM categories;

show create table categories;



--to see how many emails are repeted
SELECT
    customer_email,
    COUNT(*) AS total
FROM customers
GROUP BY customer_email
HAVING COUNT(*) > 1;



select * from customers;


--to delete repeated customer_email
WITH duplicate_customers AS (
    SELECT
        customer_id,
        ROW_NUMBER() OVER (
            PARTITION BY customer_email
            ORDER BY customer_id
        ) AS rownumber
    FROM customers
)
DELETE FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM duplicate_customers
    WHERE rownumber > 1
);



--by using common table expression deleting duplicate customer_email 


WITH duplicate_customers AS (
    SELECT
        customer_id,
        customer_email,
        ROW_NUMBER() OVER (
            PARTITION BY customer_email
            ORDER BY customer_id
        ) AS rownumber
    FROM customers
)
SELECT *
FROM duplicate_customers
WHERE rownumber > 1;

--to check how mANY null email remain
SELECT COUNT(*)
FROM customers
WHERE customer_email IS NULL;

--check wether the duplicate email remain
SELECT
    customer_email,
    COUNT(*) AS total
FROM customers
WHERE customer_email IS NOT NULL
GROUP BY customer_email
HAVING COUNT(*) > 1;





