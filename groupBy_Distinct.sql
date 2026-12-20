use my_sql_course;

create table if not exists 
stocks(
_id int primary key auto_increment ,
name varchar(30),
price varchar(30), 
total_qty varchar(30),
total_stock_rs varchar(30)
);

insert into stocks(name,price,total_qty,total_stock_rs)
values('keyword','100',1,100),
('keyword','200',1,100),
('Laptop',100,3,300),
('Laptop','400',1,400),
('LCD','100',1,100),
('LED','100',1,100),
('Mobile','100',2,200),
('Mobile','300',1,300),
('Mouse','100',1,100);

select * from stocks;
 -- C --  100 product 

select distinct name 
-- price,total_qty,total_stock_rs
from stocks;

select * from stocks;
select count(name), name 
-- price,total_qty,total_stock_rs
from stocks group by name;

select count(name),name 
from stocks group by name

