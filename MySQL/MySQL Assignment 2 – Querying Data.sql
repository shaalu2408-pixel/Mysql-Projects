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
hire_date DATE DEFAULT CURRENT_TIMESTAMP,
designation varchar(100),
department_id int,
location_id int,
salary decimal(10,2),
foreign key (location_id) references location(location_id),
foreign key (department_id) references departments(department_id)

);

--------- Add a new column named "email" to the Employees table -----------

alter table employees
add column Email varchar(35);

 ---- Modify the data type of the "designation" column in the Employees table wider range of values----------
 
alter table employees
modify designation varchar(200);

-------- Drop the “age” column from the Employees table------

alter table employees
drop column age;

  ------ Rename the “hire_date” column to “date_of_joining”--------

alter table employees
change hire_date date_of_joining date;



  ------------ Rename the "Departments" table to "Departments_Info"-----------
  
alter table departments
rename to departments_info;


---- Rename the "Location" table to "Locations"--------

alter table location
rename to locations;


------- Truncate the employees table--

truncate table employees;
 
drop table employees;

drop database employee;


------- DML insert codes ----


Insert Into departments (department_id, department_name)
values (1, 'Software  developer'),
       (2, 'Marketing'),
       (3, 'Data Science'),
       (4, 'Human Resources'),
	   (5, 'Product Management'),
       (6, 'Content Creation'),
	   (7, 'Finance'),
       (8, 'Design'),
       (9, 'Research and Development'),
	   (10, 'Customer Support'),
       (11, 'Business Development'),
       (12, 'IT'),
       (13, 'Operations');

select *from departments;

INSERT INTO location (location) 
VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

select *from location;

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)  
 VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);

select * from employees;

---- 1) Distinct Values--------
---- a query to retrieve distinct salaries from the Employees table--------

select distinct salary from employees;

---- 2) Alias by using as--------
---- Provide aliases for the "age" and "salary" columns as "Employee_Age" and "Employee_Salary", respectively.--------

select employee_id, age as Employee_Age from employees;

---- Alias by using space--------
select employee_id, salary Employee_Salary from employees;

---- 3) where clause & operators--------
--- Retrieve employees with a salary greater than ₹50000 and hired before 2016-01-01. --------

select * from employees where salary>50000;
select * from employees where hire_date<2016-01-01;

--- Find the employee whose designation is missing and fill it with "Data Scientist". --------

select * from employees where designation is null;
set sql_safe_updates=0;
UPDATE employees
 set designation = 'DATA SCIENTIST' WHERE DESIGNATION IS NULL;
 set sql_safe_updates=1;
 
 ---- sorting and grouping data--------
  ---- 1) Order by --------
    ----  Find employees sorted by department ID in ascending order and salary in descending order.  --------
 select * from employees order by department_id;
 
 select * from employees order by salary desc;
 
 --- 2) Limit --------
  ----  Display the first 5 employees hired in the year 2018.--------
 select * from employees where year(hire_date)=2018 order by hire_date limit 5;
 
  --- 3) Aggregate Functions--------
   ----  Calculate the sum of all salaries in the Finance department.--------
   
  select sum(salary) as total_finance_salary from employees as emp join departments as dep 
  on emp.department_id=dep.department_id where dep.department_name='finance';
  
  ----    Find the minimum age among all employees.--------
  select min(age) from employees;
  
   --- GROUP BY-------- 
     ----    List the maximum salary for each location. --------
  select loc.location_id,location , max(emp.salary) as max_salary from employees emp join departments dep 
  on emp.department_id=dep.department_id join location loc on emp.location_id=loc.location_id
  group by loc.location_id;
  
  
  ---      Calculate the average salary for each designation containing the word 'Analyst' --------
  select emp.designation,avg(emp.salary) as avg_salary from employees emp
  where emp.designation like '%analyst%'
  group by emp.designation;
  
  
  
  
  
    --- HAVING--------  
    --- Departments with less than 3 employees--------  
    
    select dep.department_name,count(emp.employee_id) as emp_count from departments dep
    left join employees emp
    on dep.department_id=emp.department_id
    group by dep.department_name
    having count(emp.employee_id)<3;
    
     ---  Find locations with female employees whose average age is below 30.----------------
     
     select loc.location_id, location, avg(emp.age) as avg_age from employees emp 
     join departments dep on emp.department_id=dep.department_id
     join location loc on emp.location_id=loc.location_id 
     where emp.gender='f'
     group by loc.location_id 
     having avg(emp.age)<30;
     
   --- joins-------
   -------- inner joins---
   -------- List employee names, their designations, and department names where employees are assigned to a department. ---
  
  select emp.employee_name, emp.designation, dep.department_name from employees emp
   inner join departments dep
   on emp.department_id=dep.department_id;
   
   -------- left  joins---
-------- List all departments along with the total number of employees in each department, including departments with no employees.---
select dep.department_id, dep.department_name, count(emp.employee_id) as total_employees from departments dep
left join employees emp
    on dep.department_id = emp.department_id
group by dep.department_id, dep.department_name
order by dep.department_id;
      
         -------- right joins---
          -------- Display all locations along with the names of employees assigned to each location. If no employees are assigned to a location, display 
        -------   NULL for employee name.---
      
      select loc.location_id,loc.location,emp.employee_id,emp.employee_name
      from employees emp
      right join location loc
      on loc.location_id=emp.location_id;
   