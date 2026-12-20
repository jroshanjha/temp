-- create database if not exists my_sql_course;
use my_sql_course;

create table if not exists customers(
customer_id int primary key auto_increment,
first_name varchar(30),
last_name varchar(30),
email varchar(50),
password varchar(30),
shipping_addreess text,
billing_address text
);

create table if not exists product(
product_id int primary key auto_increment,
price varchar(80),
stock_quantity varchar(50),
category varchar(30),
image_url varchar(50)
);

show tables; 
describe product;
describe customers;


insert into customers(first_name,last_name,email,password,shipping_addreess,billing_address)
values
('Roshan','jha','jroshan731@gmail.com','xyz123','delhi','noida sector 51'),
('Rohit','sharma','rohit@gmail.com','rohit123','nagpur','ahmedabad'),
('Virat','kohli','vk@gmail.com','vk@23','Delhi','Bangalure'),
('Shubam','gil','gil@gmaill.com','sgil123','Delhi','Ahemdabad'),
('Kl','Rahul','klrahul@gmail.com','kl@123','Ahemdabad','Ahemdabad');


insert into product(price,stock_quantity,category,image_url)
values('25','100','grocessory','mirch powder'),
('32000','100','technical','laptop'),
('500','50','hardware','mouse'),
('750','50','hardware','keywords'),
('120','100','education','pentab'),
('150','100','education','books')
;

select * from customers;

select a.* from customers as a
join customers as b
on a.first_name = b.last_name

select a.* from customers as a
join customers as b
on a.first_name = b.email

select a.* from customers as a
join customers as b
on a.shipping_addreess = b.billing_address

select a.* from customers as a , customers as b
 where a.shipping_addreess = b.billing_address
 and a.shipping_addreess = 'delhi'
 
 select a.* from customers as a , customers as b
 where a.shipping_addreess = b.billing_address
 and b.shipping_addreess = 'delhi'
-- where pro.price = pro1.stock_quantity;

update customers set billing_address = 'Nagpur'
where customer_id = 2

