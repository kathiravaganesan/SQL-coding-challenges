create database employee;
use employee;
create table location(
location_id int primary key,
location_name varchar(30) not null);
create table Departments(
department_id int primary key,
department_name varchar(100) not null
);
create table employees(
employee_id int primary key,
employee_name varchar(50) not null,
gender enum("M","F"),
age int,
hire_date date,
designation varchar(100) not null,
department_id int,
location_id int,
salary decimal(10,2),
Foreign key (department_id) references Departments(department_id),
Foreign key ( location_id) references location(location_id)
);
alter table employees
add column Email varchar(100);
alter table employees
modify column designation varchar(150);
alter table employees
drop column age;
alter table employees
rename column hire_date to date_of_joining;
alter table Departments
rename to Departments_info;
alter table location
rename to Locations;
Truncate table employees;
drop table employees;
drop database employee;
create database employee;
use employee;
CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M','F')),
    age INT CHECK (age >= 18),
    hire_date DATE,
    department_id INT,
    location_id INT,
    FOREIGN KEY (department_id) REFERENCES Department(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
ALTER TABLE Employees
MODIFY hire_date DATETIME DEFAULT CURRENT_TIMESTAMP;
select*from employees;

