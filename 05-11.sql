 
create database if not exists my_sql_course;
-- drop database if exists my_sql_course;
use my_sql_course;

-- create table if not exists my_course(
-- id int(110) ,
-- course_name varchar(30),
-- fees varchar(20) ,
-- c_code varchar(10)
-- );

create table if not exists students(

id int primary key  auto_increment,
s_name varchar(30) unique not null,
age  varchar(3) check(age>18),
email varchar(20) unique not null ,
phone varchar(10) default '9205734294' ,
address text CHECK (address IN ('noida', 'delhi', 'Punjab'))

);

select * from students;id
-- show tables;

-- describe table my_course;

-- INSERT INTO students(id,s_name,email,phone,address)
-- values(12,'techitsolution','tech@gmail.com','9205734294','noida sector - 51'),
-- (13,'akash','akash@123','123456780','delhi'),
-- (14,'hema','hema@123','0987654321','Noida'),
-- (15,'gayathri','ga@gmail.com','123456','Delhi')

-- describe table students

select * from students;

-- alter table students add column degree varchar(30);

-- alter table students rename column degees to degrees;

-- alter table students drop column degrees;

-- alter table students add dob date ;

-- alter table students alter column dob datetime;

-- ALTER TABLE stu
-- MODIFY COLUMN dob datetime;

-- truncate table students;

-- drop table if exists students;

