CREATE database Employee;
USE Employee;
show databases;
CREATE table Departments (department_id int primary key,
department_name varchar(100));
describe Departments;
CREATE table location (Location_id int primary key,
location varchar(30));
describe location;
CREATE table Employee (employee_id int primary key,
employee_name varchar(50), 
gender enum('M', 'F'),
age int, hire_date date,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),

foreign key (department_id)
references Departments(department_id),

foreign key (location_id)
references Location(Location_id));
describe Employee;
rename table Employee to Employees;
describe Employees;
alter table Employees
add email varchar(100);
describe Employees;
alter table Employees
modify column designation varchar(150);
describe Employees;
alter table Employees
drop column age;
describe Employees;

alter table Employees
rename column hire_date to date_of_joining;
describe Employees;
rename table Departments to Departments_info;
show tables;
select * from Employees;
select * from Departments_info;
set foreign_key_checks = 0;
truncate table Departments_info;
set foreign_key_checks = 1;
select * from Departments_info;
use employee;
select database();
drop table if exists Employee.Employees;
drop database if exists Employee;

create database employee;
use employee;

create table departments (department_id int primary key,
department_name varchar(100) not null unique);
describe departments; 

create table location (location_id int primary key auto_increment,
location varchar(30) not null unique);
describe location;

create table employees (employee_id int primary key auto_increment,
employee_name varchar(100) not null,
gender enum ('M' , 'F'),
date_of_joining date,
designation varchar (150),
department_id int,
location_id int,
salary decimal (10,2),
email varchar (100) unique,

foreign key (department_id)
references departments (department_id),

foreign key (location_id)
references location (location_id));
describe employees;

select database();
create table employees (
employee_id int primary key auto_increment,
employee_name varchar(100) not null,
gender enum('M','F'),
date_of_joining date,
designation varchar(150),
department_id int,
location_id int,
salary decimal(10,2),
email varchar(100) unique,

foreign key (department_id)
references departments(department_id),

foreign key (location_id)
references location(location_id));
describe employees;

insert into employees(gender, designation)
values ('M', 'Sales Executive');

alter table employees
change date_of_joining hire_date date default(current_date);

alter table employees
add age int check (age >= 18);

alter table employees
modify employee_name varchar(50) not null;

alter table employees
modify designation varchar(100);
describe employees;
show create table employees;

select database() as current_database;
select
constraint_name,
constraint_type
from information_schema.table_constraints
where table_schema = database()
and table_name = 'employees';

select database();
show create table location;
describe location;
show index from location;
describe location;
describe departments;