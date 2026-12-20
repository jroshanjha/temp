
use my_course;

-- show tables;

-- select * from customers;

-- 4. Concatenation Operator:

-- select last_name + 2 from customers;

-- SELECT first_name || ' ' || last_name as full_name  FROM customers;

-- select (first_name=' ,'+last_name) as name from customers;

show tables;

select product_id from product

except

select product_id from items;


select * from orders;

select * from customers;

-- select customer_id,email,shipping_addreess,billing_address from customers 

-- union 

-- select order_id,order_date,status,total_amt from orders

select customer_id from customers 

except

select customer_id from orders

SELECT COUNT(*) FROM mysql.user;
-- union 
-- INTERSECT
-- customer_id  -- custoemr_id



SELECT
    CAST('10' AS SIGNED) * 20 AS cast_ver,
    CONVERT('10', SIGNED) * 20 AS convert_ver;
    
    SELECT EXTRACT(YEAR FROM NOW()) AS current_year, EXTRACT(MONTH FROM NOW()) AS current_month;


SELECT COALESCE(NULL, NULL, 'Third', 'Fourth');