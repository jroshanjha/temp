
use my_course;

-- describe employees;
-- describe customers;
-- describe product;
-- describe orders;
-- describe items;

-- select * from items;
-- select * from orders;
-- select * from product;
-- select * from employees;
-- select * from customers;

-- alter table employees drop column fees;


--  alter table employees add column fees varchar(30);
 
--  alter table employees add check (fees='25000');

-- alter table employees add constraint check_col check( fees='25000');

-- alter table employees drop constraint check_col;

-- insert into employees(username,email,dob,position,salary,address,fees)
-- values('Suman kumari','suman@gmail.com','05-09-1998','teacher','18000','delhi 1001','22000');

-- describe employees;

-- select username,email,dob,salary from employees;

-- select * from employees where username ='Suman kumari';

-- select username,email,dob,position,salary from employees where email = 'karan@gmail.com';

-- select * from employees;
-- select * from employees where position = 'developer';

-- select username,email,salary from employees where salary ='22000';

-- select * from items where quantity = 500;

-- select * from items;

-- DELETE FROM items where order_item_id = 2;

-- DELETE FROM items where order_item_id = 4;

-- truncate table employees;

-- select * from items;

-- insert into employees(username,email,dob,position,salary,address)
-- values('Suman kumari','suman@gmail.com','05-09-1998','teacher','18000','delhi 1001'),
-- ('Anil Kumar','anil@gmial.com','01-01-2000','developer','22000','Ghazibad'),
-- ('Karan','karan@gmail.com','01-05-1999','Students','20000','Noida'),
-- ('Hemu','Hemu@gmail.com','01-01-1998','Developer','25000','Noida')
 
 
 -- select * from employees;
--  
--  
--  update employees set fees ='2500' where emp_id = 3;

-- update employees set  address ='Delhi',fees ='2500' where emp_id = 2;
 
 select * from items;
 
 -- SELECT order_item_id,order_id,quantity * 2 AS increased_val, item_price / 3 as item_dis fROM items;
 -- item_price / 3 as item_dis fROM items;
 
 -- select * from items where order_item_id = 1
 
 -- select * from items where quantity  != 50  -- <>
 
--  select * from employees where salary <= 20000;

-- select * from customers where first_name = 'rohit' and shipping_addreess = 'nagpur';

-- select * from customers where first_name = 'rohit' or billing_address != 'ahmedabad';
 

--  SELECT 'Hello ' || 'World!';
--  
--  SELECT CONCAT('Hello ', 'World!');
--  
--  
--  select * from customers;
--  
--  SELECT 
--   concat( first_name,' ',last_name) AS full_name
-- FROM customers;


-- SELECT CONCAT(first_name, ' ', last_name, ', Born ', email) as details
-- FROM customers;

-- SELECT CONCAT(first_name, ' ', last_name) AS full_name
-- FROM customers;


-- SELECT concat(first_name + ' ' + last_name ) AS full_name
-- FROM customers;
 
 
 -- select * from customers where email not in('jroshan731@gmail.com');
 
--  select * from customers where email in('');
 
 -- select * from employees where fees is not null;
 
 
 -- select * from customers where first_name like "_o%";

-- select * from customers where first_name like "%%";

-- select * from customers where first_name like "v%";

-- select * from orders;

-- SELECT * FROM orders WHERE order_date BETWEEN '2023-01-01' AND '2023-02-5';

-- update orders set order_date = '2023-02-5' where order_id = 5;

-- select * from orders where total_amt between 1000 and 1500;

-- select * from customers where first_name like "_o%"
 
-- select * from orders order by order_date desc;


select count(*) as total from orders ;

-- select sum(total_amt) as total from orders ;

-- select max(total_amt) as maxmium from orders ;

-- select min(total_amt) as minimum from orders ;



select avg(total_amt) as average from orders ;


SELECT max(total_amt) AS min_value
FROM orders;

-- select * from orders ;

SELECT 
  MAX(total_amt) AS highest_price,
  MIN(total_amt) AS lowest_price
FROM orders;


select * from orders;

select max(total_amt) from orders;

describe orders;

ALTER TABLE orders
MODIFY COLUMN total_amt int;

alter table orders modify total_amt varchar int;
-- SELECT order_date, avg(total_amt) AS avg_salary
-- FROM orders
-- GROUP BY order_date
-- HAVING AVG(total_amt) > 750;

-- SELECT order_date, sum(total_amt) AS avg_salary
-- FROM orders
-- GROUP BY order_date
-- HAVING AVG(total_amt) > 750;

-- SELECT order_date, sum(total_amt) AS avg_salary
-- FROM orders
-- GROUP BY order_date
-- HAVING sum(total_amt) > 1000;


CREATE Database self_practices;

-- ..............................
USE self_practices;

CREATE TABLE employee_salary (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    salary int
);

INSERT INTO employee_salary(name,salary) VALUES('Ravi',1200),('Rohit',750),('Roshan',1000),('Faiyaj',500);

SELECT * FROM employee_salary;

UPDATE employee_salary SET name='Shyam', salary=600 WHERE id=2;


SELECT MIN(salary) FROM employee_salary;
SELECT MAX(salary) FROM employee_salary;

SELECT MIN(salary),MAX(salary) FROM employee_salary;

INSERT INTO employee_salary(name,salary) VALUES('Sneha',800);
