create database employee;
use employee;

create table departments( 
department_id int unique primary key,
department_name varchar(100) not null

);

create table location(
location_id int unique auto_increment primary key,
location varchar(30) not null

);

create table employees(  
employee_id int unique auto_increment primary key,
employee_name varchar(50) not null,
gender enum("m","f") not null,
age int  check(age>=18),
hire_date date default current_timestamp,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),
foreign key (location_id) references location(location_id),
foreign key (department_id) references departments(department_id)

);

--- Add a new column named "email" to the Employees table ---

alter table employees
add column Email varchar(35);

 ---- Modify the data type of the "designation" column in the Employees table wider range of values---
 
alter table employees
modify designation varchar(200);

-- Drop the “age” column from the Employees table--

alter table employees
drop column age;

  -- Rename the “hire_date” column to “date_of_joining”--

alter table employees
 change hire_date  date_of_joining date;
  
-- Rename the "departments" table to "departments_info"--
 
alter table departments
rename to departments_info;

-- Rename the "Location" table to "Locations"--

alter table location
rename to locations;

-- Truncate the employees table--

truncate table employees;

 -- drop the employees table--
 
drop table employees;

 -- drop the employees database--
 
drop database employee;
