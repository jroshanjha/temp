-- create database if not exists jroshan;

-- create database if not exists my_db;

use my_db;

-- show databases;
-- show tables


-- drop database if exists my_db;

-- drop database if exists jroshan;

create table if not exists stu(
id int primary key  auto_increment,
s_name varchar(30) unique not null,
age  varchar(3) check(age>18),
email varchar(20) unique not null ,
phone varchar(10) default '9205734294' ,
address text CHECK (address IN ('noida', 'delhi', 'Punjab'))
);

-- INSERT INTO stu(s_name,age,email,phone,address)
-- values('techitsolution','20','tech@gmail.com','9205734294','noida'),
-- ('akash','20','akash@123','123456780','delhi'),
-- ('hema','20','hema@123','0987654321','noida'),
-- ('gayathri','20','ga@gmail.com','123456','Delhi')


truncate table stu;

select s_name,age,email from stu;

alter table stu add column city varchar(30) check(city in('N','A','F'));

alter table stu add column degree varchar(30);

alter table stu rename column degree to degrees;

alter table stu drop column degrees;

alter table stu add dob date ;


ALTER TABLE stu
MODIFY COLUMN dob datetime;

drop table stu;

describe stu;
