-- create database if not exists my_course;

use my_course;

-- create table if not exists customers(
-- customer_id int primary key auto_increment,
-- first_name varchar(30),
-- last_name varchar(30),
-- email varchar(50),
-- password varchar(30),
-- shipping_addreess text,
-- billing_address text
-- );

-- create table if not exists product(
-- product_id int primary key auto_increment,
-- price varchar(80),
-- stock_quantity varchar(50),
-- category varchar(30),
-- image_url varchar(50)
-- );

-- create table if not exists orders1(
-- order_id int primary key auto_increment,
-- customer_id int (50),
-- order_date date,
-- status varchar(30),
-- total_amt varchar(30),
-- FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
-- );

-- create table if not exists items1(
-- order_item_id int primary key auto_increment,
-- order_id int,
-- product_id int,
-- quantity varchar(30),
-- item_price varchar(30),
-- FOREIGN KEY (order_id) REFERENCES orders1(order_id),
-- FOREIGN KEY (product_id) REFERENCES product(product_id)
-- );

-- create table if not exists employees(
-- emp_id int primary key auto_increment,
-- username varchar(30),
-- email varchar(30),
-- dob varchar(30),
-- position varchar(30),
-- salary varchar(30),
-- address text
-- );

-- describe employees;

-- insert into employees(username,email,dob,position,salary,address)
-- values
-- ('jroshan','jroshan731@gmail.com','05-08-2020','s developer','50000','noida sector 51'),
-- ('karan','karan@gmail.com','01-01-2020','bca students','25000','noida sector 73'),
-- ('akash','akash@gmail.com','01-01-2020','btech','25000','ghazibad'),
-- ('hema','hema@gmail.com','01-01-2020','btech','25000','noida sector 52')
-- ;

-- * means fetch all column value
-- select * from employees;

-- select * from employees where dob='01-01-2020' and salary = '25000'

-- select * from employees where emp_id= 2

-- select username,email,salary from employees;

-- insert into customers(first_name,last_name,email,password,shipping_addreess,billing_address)
-- values
-- ('Roshan','jha','jroshan731@gmail.com','xyz123','delhi','noida sector 51'),
-- ('Rohit','sharma','rohit@gmail.com','rohit123','nagpur','ahmedabad'),
-- ('Virat','kohli','vk@gmail.com','vk@23','Delhi','Bangalure'),
-- ('Shubam','gil','gil@gmaill.com','sgil123','Delhi','Ahemdabad'),
-- ('Kl','Rahul','klrahul@gmail.com','kl@123','Ahemdabad','Ahemdabad');

-- insert into product(price,stock_quantity,category,image_url)
-- values('25','100','grocessory','mirch powder'),
-- ('32000','100','technical','laptop'),
-- ('500','50','hardware','mouse'),
-- ('750','50','hardware','keywords'),
-- ('120','100','education','pentab'),
-- ('150','100','education','books')
-- ;


-- insert into orders(customer_id,order_date,status,total_amt)
-- values(1,current_date(),'active','1500'),
-- (1,current_date(),'delivery','750'),
-- (2,current_date(),'running','1200'),
-- (3,current_date(),'active','1000'),
-- (4,current_date(),'running','150'),
-- (5,current_date(),'delivery','345')
-- ;

-- insert into items(order_id,product_id,quantity,item_price)

-- values(1,1,'50','250'),
-- (1,2,'100','2000'),
-- (2,2,'500','500'),
-- (3,3,'645','1000'),
-- (4,4,'100','120')
-- ;

insert into employees(fullname,email,dob,position,address)
values('Suman kumari','suman@gmail.com','05-09-1998','teacher','delhi 1001'),
('Anil Kumar','anil@gmial.com','01-01-2000','developer','Ghazibad'),
('Karan','karan@gmail.com','01-05-1999','Students','Noida'),
('Hemu','Hemu@gmail.com','01-01-1998','Developer','Noida')

show tables;

describe students;

select * from product;
