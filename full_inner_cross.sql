use my_sql_course;

create table if not exists table1(
id int auto_increment primary key,
country varchar(100) not null
);

create table if not exists table2(
Date datetime not null,
country_id int(30) not null,
Units varchar(50) not null
);

insert into table1(country)
values('Inida'),
('Chennai Super Kings'),
('Delhi Capitals'),
('Gujarat Titans'),
('Kolkata Knight Riders'),
('Lucknow Super Giants'),
('Mumbai Indians'),
('Punjab Kings'),
('Royal Challengers Bangalore'),
('Rajasthan Royals'),
('Sunrisers Hyderabad');

insert into table2(Date,Country_id,Units)
values(current_timestamp(),1,1),
(current_timestamp(),1,22),
(current_timestamp(),1,23),
(current_timestamp(),1,24),
(current_timestamp(),2,22),
(current_timestamp(),2,20),
(current_timestamp(),2,17),
(current_timestamp(),3,24),
(current_timestamp(),3,20),
(current_timestamp(),3,19),
(current_timestamp(),4,16),
(current_timestamp(),4,21),
(current_timestamp(),4,19),
(current_timestamp(),5,20),
(current_timestamp(),5,22),
(current_timestamp(),5,23),
(current_timestamp(),6,21),
(current_timestamp(),6,18),
(current_timestamp(),6,19),
(current_timestamp(),7,18),
(current_timestamp(),7,25),
(current_timestamp(),7,19),
(current_timestamp(),8,20),
(current_timestamp(),8,21),
(current_timestamp(),8,23),
(current_timestamp(),9,18),
(current_timestamp(),9,19),
(current_timestamp(),9,21);

SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM
    orders
INNER JOIN
    customers ON orders.customer_id = customers.customer_id;
    
SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM
    orders
LEFT JOIN
    customers ON orders.customer_id = customers.customer_id;
    
SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM
    orders
RIGHT JOIN
    customers ON orders.customer_id = customers.customer_id;
    
SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM
    orders
FULL JOIN
    customers ON orders.customer_id = customers.customer_id;
    
SELECT
    orders.order_id,
    orders.order_date,
    customers.customer_name
FROM
    orders
CROSS JOIN
    customers;
    