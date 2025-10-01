# DDL
#1. create command (to create a new object)
create database pw;
use pw;
create table courses
(c_id varchar(10), c_name varchar(20) default ('NULL'), faculty varchar(30), student_intake int );
select * from courses;

#2. alter command(to modify existing object)
alter table courses add column c_credit int;
select * from courses;

# 3.rename command( to renames a databases object)
alter table courses rename to pw_courses; 
select * from pw_courses;
insert into pw_courses values
("23a","DBMS","raj",30,3);


#4. truncate command(to delete all tuples from  a table but keep its structures)
truncate table pw_courses;
select * from pw_courses;


#5. drop (to delete object permanently)
drop table pw_courses;

#Create students table with PRIMARY KEY and NOT NULL constraint
create table students 
    (id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL);


#Create users table with UNIQUE constraint
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);

#Create employees table with NOT NULL constraint
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

#Create products table with CHECK constraint
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    price DECIMAL(10,2) CHECK (price > 0)
);

#Create accounts table with DEFAULT constraint
CREATE TABLE accounts (
    acc_id INT PRIMARY KEY,
    balance DECIMAL(10,2) DEFAULT 0.00
);

#Create orders table with FOREIGN KEY constraint
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(id)
);

#practices some concepts 
use pw;
create table courses
(c_id varchar(10), c_name varchar(20) default ("maths"), faculty varchar(30), student_intake int );
insert into courses values
("23a","rdbms","raj",30);

drop table courses;
use pw;

create table courses
(c_id varchar(10), c_name varchar(20) default ("maths"), faculty varchar(30), student_intake int );
insert into courses values
("23a","rdbms","raj",30);
insert into courses(c_id,faculty,student_intake) values
("23a","raj verma",30);
select * from courses;
alter table courses add column c_credit int not null;
insert into courses values
("23a","rdbms","raj",30,4);
insert into courses(c_id,faculty,student_intake,c_credit) values
("23a","raj verma",30, 3);
select * from courses;
drop table courses;
create table courses
(c_id varchar(10), c_name varchar(20) default ("maths"), faculty varchar(30), student_intake int );
insert into courses values
("23a","rdbms","raj",30);
insert into courses(c_id,faculty,student_intake) values
("23a","raj verma",30);
select * from courses;
alter table courses add column c_credit int not null;
insert into courses values
("23a","rdbms","raj",30,4);
insert into courses(c_id,faculty,student_intake,c_credit) values
("23a","raj verma",30, 3);
select * from courses;
drop table courses;
alter table courses add column c_credit int not null;
insert into courses values
("23a","rdbms","raj",30,4);
insert into courses(c_id,faculty,student_intake,c_credit) values
("23a","raj verma",30, 3);
select * from courses;
alter table courses add column c_credit int not null;
use pw;
create table courses
(c_id varchar(10), c_name varchar(20) default ('NULL'), faculty varchar(30), student_intake int );
alter table courses add column c_credit int not null;
select * from courses;
insert into courses values
("23a","rdbms","raj",30,4);
insert into courses(c_id,faculty,student_intake,c_credit) values
("23a","raj verma",30, 3);
use pw;
alter table courses 
rename to pw_course;
select * from pw_course;

#DML commands(select,insert,update and delete)

drop database pw;
create database pw;
use pw;
create table courses
(c_id varchar(10) primary key,c_name varchar(25) not null,faculty varchar(50) not null,intake int not null,dilevary varchar(30) default "ONLINE");
insert into courses
values("ds101","data science","raghav",50,"hybrid"),("ai102","AI","ravi",59,"live");
select * from courses;
insert into courses(c_id,c_name,faculty,intake)
values("ml103","ML","ritesh",100);
select * from courses;

update courses
set faculty = "ravishanker" 
where c_id ="ml103";
alter table courses 
rename column dilevary to delivery;
select * from courses;
select * from courses
where delivery ="online";
delete from courses
where c_id ='ds101';
select * from courses;
insert into courses
values("ds101","data science","raghav",50,"hybrid"),("ai103","AI","ravi",59,"live");
select * from courses;

# practices some query
use world;
select * from city;
select * from country;
select Name,Continent,IndepYear,round(Population/SurfaceArea,0) as density_pop from country;
show databases;
use world;
show tables;
alter table city rename to world_city;
select * from world_city;
show tables;

#order by , limit and offset command

select Name,Continent,IndepYear,round(Population/SurfaceArea,0) as density_pop from country
order by density_pop desc
limit 10;
#question select 10 to 20 top per_gnp  from country table
select Name,Continent, round(Population/SurfaceArea,0) as density_pop,
round(GNP*1000000/Population,0)as per_gnp,LifeExpectancy
 from country
 order by per_gnp desc
 limit 10
 offset 5;
select Name,Continent, region,round(Population/SurfaceArea,0) as density_pop,
round(GNP*1000000/Population,0)as per_gnp,LifeExpectancy
 from country
 order by region desc ,per_gnp desc;
 
 
 ## filtering of data where and having
 show databases;
 use world;
 select Name,continent,region,lifeexpectancy from country
 where lifeexpectancy > 80
 order by lifeexpectancy desc;
 use sakila;
 show tables;
 select* from film_actor;
 use world;
 select name from country
 where region in ('asia'or'europe');
 
 select name,continent ,gnp ,lifeexpectancy from country
 where lifeexpectancy between 75 and 85
 order by lifeexpectancy;
 
 select * from country
 where region like "a%"
 order by region;
  select * from country
 where region like "a%a"
 order by region;
  select * from country
 where continent like "a__a"
 order by continent;
  select * from country
 where continent not like "a__a"
 order by continent;
 
select * from country
where continent between "a%" and "europe"
order by continent desc;
use sakila;
show tables;
select * from film;
select title ,rental_rate, release_year from film
where release_year like 2006;  
select title ,rental_rate, release_year from film
where release_year between  2006 and 2025
order by release_year desc;

use world;
select * from country;
select sum(population) as Total_pop
from country;


