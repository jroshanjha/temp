use my_course;

show tables;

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

-- describe employees;
select * from employees;
-- alter table employees add column fees varchar(30);

-- alter table employees add check (fees='25000');
-- alter table employees drop column fees;

-- alter table employees add constraint check_col check( fees='25000');


-- insert into employees(username,email,dob,position,salary,address,fees)
-- values('Suman kumari','suman@gmail.com','05-09-1998','teacher','18000','delhi 1001','22000');

-- alter table employees drop constraint check_col;
-- ALTER TABLE employees
-- ADD CONSTRAINT check_col CHECK (fees = 'india');

select * from employees;

-- select username,email,dob,salary from employees;

-- select * from employees where username ='Hemu';

-- select username,email,dob,position,salary from employees where email = 'karan1@gmail.com';

-- select * from employees where position = 'developer';

-- select username,email,salary from employees where salary ='22000';

select * from items;

-- insert into employees(username,email,dob,position,salary,address)
-- values('Suman kumari','suman@gmail.com','05-09-1998','teacher','18000','delhi 1001'),
-- ('Anil Kumar','anil@gmial.com','01-01-2000','developer','22000','Ghazibad'),
-- ('Karan','karan@gmail.com','01-05-1999','Students','20000','Noida'),
-- ('Hemu','Hemu@gmail.com','01-01-1998','Developer','25000','Noida')

-- DELETE FROM items where order_item_id = 2;

-- truncate table employees;

-- select * from items;

-- SELECT order_item_id,order_id,quantity * 2 AS increased_val, item_price / 3 as item_dis fROM items;

-- update employees set fees ='2500' where emp_id = 3;

-- update employees set  address ='Noida',fees ='2500' where emp_id = 2;

select * from orders;

-- SELECT * FROM orders WHERE total_amt <> 1200;

-- SELECT * FROM orders WHERE 
-- -- (status = 'active' AND total_amt > 500) OR 
-- (status = 'running');


-- SELECT * FROM orders WHERE  total_amt not in(1000);

-- SELECT * FROM orders WHERE  total_amt in(1500,750,150);


select * from orders;

SELECT * FROM orders WHERE order_date BETWEEN '2023-01-01' AND '2023-02-5';

update orders set order_date = '2023-02-5' where order_id = 5;

select * from orders where total_amt between 1000 and 1500;


-- update customers set email = '' where customer_id = 2;

-- SELECT * FROM customers WHERE email IS NULL or email = '';

-- select * from customers where first_name like "_%"

-- select * from customers where first_name like "%%";
-- select * from customers where first_name like "R%";

-- select * from customers where first_name like "_o%"