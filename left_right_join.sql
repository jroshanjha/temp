
-- select cus.customer_id,cus.first_name,cus.email,
--        cus.shipping_addreess,cus.billing_address,
--        ord.status
--  from customers as cus
-- left join orders as ord 
-- on ord.customer_id = cus.customer_id

-- group by cus.customer_id
-- ord.customer_id,cus.customer_id,ord.status

-- select cus.customer_id,cus.first_name,cus.email,
--        cus.shipping_addreess,cus.billing_address,
--        ord.status
--  from customers as cus
-- right join orders as ord 
-- on ord.customer_id = cus.customer_id

-- select item.*,pro.price from items as item 

-- right join product as pro 
-- on pro.product_id = item.product_id

-- select item.*,pro.price,ord.total_amt from items as item 

-- left join product as pro 
-- on pro.product_id = item.product_id

-- left join orders as ord on 
-- ord.order_id = item.order_id
-- select item.*,pro.price,ord.total_amt from items as item 
-- left join product as pro 
-- on pro.product_id = item.product_id
-- right join orders as ord on 
-- ord.order_id = item.order_id

select item.*,pro.price,ord.total_amt from items as item 

right join product as pro 
on pro.product_id = item.product_id

left join orders as ord on 
ord.order_id = item.order_id
-- -----------------------------------------
-- -----------------------------------------
-- -----------------------------------------

create database if not exists my_sql_course;

show databases;

use my_sql_course;

drop database if exists my_sql_course;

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

drop table customers;
drop table product;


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

truncate table customers; 
truncate table product;
select * from customers;

select * from product;

select pro.* from product pro, product pro1
where pro.price = pro1.stock_quantity;

select pro.* from product as pro
join product as pro1
on pro.price = pro1.stock_quantity


select pro.* from product as pro
join product as pro1
on pro.price = pro1.price
-- where pro.price = pro1.stock_quantity;

update product set stock_quantity = 500 
where product_id= 2

create table if not exists items(
order_item_id int primary key auto_increment,
order_id int,
product_id int,
quantity varchar(30),
item_price varchar(30)
);

create table if not exists orders(
order_id int primary key auto_increment,
customer_id int (50),
order_date date,
status varchar(30),
total_amt varchar(30)
);
insert into orders(customer_id,order_date,status,total_amt)
values(1,current_date(),'active','1500'),
(1,current_date(),'delivery','750'),
(2,current_date(),'running','1200'),
(3,current_date(),'active','1000'),
(4,current_date(),'running','150'),
(5,current_date(),'delivery','345')
;

insert into items(order_id,product_id,quantity,item_price)

values(1,1,'50','250'),
(1,2,'100','2000'),
(2,2,'500','500'),
(3,3,'645','1000'),
(4,4,'100','120')
;















