Create database Vidu;
show databases;
create table emp (EID int primary key, Ename varchar(25), salary decimal(9,4));
describe emp;
show tables;
alter table emp Add column city varchar(25) default"Thane";
alter table emp modify column salary decimal(7,2);
alter table emp drop column city;
insert into emp values(101, "Vidu", 50.28964),(102, "Devil", 60.28964),(103, "Dodo", 89.28964);
select * from emp;
truncate table emp;
drop table emp;

create table Client_Master (CLIENT_NO varchar(6) primary key, 
CNAME varchar(20) not null, ADDRESS1 varchar(30), ADDRESS2 varchar(30), 
CITY varchar(15), PINCODE int(4),STATE varchar(15));
describe Client_Master;
alter table Client_Master Add column BALDUE int;
alter table Client_Master modify column CITY varchar(20) default"Mumbai";
insert into Client_Master values ("C17", "Vidisha", "Maratha Section", "Ulhasnagar","Thane", 421004,"Maharasthtra", 10);
insert into Client_Master values ("C2", "Saarthi", "Section-48", "Airoli","Thane", 46588,"Maharasthtra", 15);
insert into Client_Master values ("C32", "Sakshi", "Section-65", "Airoli","Thane", 46577,"UP", 45);
insert into Client_Master values ("C39", "Siddhi", "Section-56", "Dombivli","Thane", 45796,"Maharasthtra", 45);
insert into Client_Master values ("C41", "lubdha", "Section-75", "Ambernath","Thane", 43104,"Maharasthtra", 41);
insert into Client_Master values ("C45", "Mahati", "Section-45", "Bandhup","Mumbai", 46845,"Maharasthtra", 75);
insert into Client_Master values ("C48", "Jash", "Section-74", "panvel","Navi Mumbai", 74858,"Karnatak", 15);
insert into Client_Master values ("C56", "Sarvesh", "Section-36", "Alibagh", "Mumbai",46588,"Goa", 85);

select * from Client_Master;

create table Product_Master (PRODUCTION varchar(6) primary key, DESCRIPTION varchar(15) Not Null, 
PROFITPERCENT decimal(4,2) Not Null, UNITMEASURE varchar(10) Not Null, QTYONHAND decimal(8,6) Not Null, 
REORDERLVL decimal(8,5) Not Null, SELLPRICE decimal(8,2) Not Null, COSTPRICE decimal(8,2) Not Null);

describe Product_Master;

insert into Product_Master values("P1", "Strong", 15.45, 5, 4, 100, 86, 80);
insert into Product_Master values("P2", "Eligant", 45.68, 78, 7, 1, 86, 80);
insert into Product_Master values("P3", "Useful", 84.56, 75, 70, 65, 100, 95);

select * from Product_Master;

show databases;
show tables;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    join_date DATE,
    city VARCHAR(50)
);

INSERT INTO employees (emp_id, first_name, last_name, department, salary, join_date, city) VALUES
(1, 'Amit', 'Sharma', 'Sales', 45000, '2021-01-12', 'Mumbai'),
(2, 'Priya', 'Patil', 'HR', 52000, '2020-11-05', 'Pune'),
(3, 'Rohan', 'Desai', 'IT', 70000, '2019-04-18', 'Delhi'),
(4, 'Sneha', 'Kulkarni', 'Finance', 65000, '2022-03-09', 'Nashik'),
(5, 'Vikas', 'Naik', 'Sales', 48000, '2021-07-22', 'Mumbai'),
(6, 'Kiran', 'Joshi', 'IT', 72000, '2020-02-14', 'Bangalore'),
(7, 'Meera', 'Shetty', 'HR', 54000, '2019-06-30', 'Chennai'),
(8, 'Suresh', 'Kale', 'Marketing', 50000, '2021-09-11', 'Pune'),
(9, 'Ananya', 'Gore', 'Finance', 62000, '2020-12-25', 'Mumbai'),
(10, 'Rahul', 'Chopra', 'IT', 75000, '2018-10-10', 'Delhi'),
(11, 'Divya', 'Rane', 'Sales', 46000, '2022-08-15', 'Mumbai'),
(12, 'Arjun', 'Jadhav', 'Operations', 58000, '2021-02-18', 'Nagpur'),
(13, 'Nisha', 'Sawant', 'HR', 53000, '2019-11-27', 'Pune'),
(14, 'Harsh', 'Pandey', 'IT', 78000, '2020-03-03', 'Bangalore'),
(15, 'Preeti', 'Mhatre', 'Finance', 64000, '2021-06-14', 'Mumbai'),
(16, 'Tanmay', 'Yadav', 'Sales', 47000, '2022-01-19', 'Nashik'),
(17, 'Rita', 'More', 'Marketing', 51000, '2021-05-21', 'Pune'),
(18, 'Deepak', 'Mishra', 'Operations', 60000, '2020-08-08', 'Delhi'),
(19, 'Sanjana', 'Khan', 'HR', 55000, '2022-03-25', 'Chennai'),
(20, 'Mahesh', 'Patel', 'IT', 77000, '2019-12-30', 'Bangalore'),
(21, 'Komal', 'Deshmukh', 'Finance', 63000, '2021-04-13', 'Mumbai'),
(22, 'Imran', 'Shaikh', 'Sales', 49000, '2022-06-07', 'Pune'),
(23, 'Sakshi', 'Pawar', 'Marketing', 52000, '2020-01-29', 'Mumbai'),
(24, 'Ajay', 'Thakur', 'Operations', 59000, '2021-08-20', 'Nagpur'),
(25, 'Mohan', 'Gupta', 'HR', 56000, '2019-05-15', 'Delhi'),
(26, 'Neha', 'Tiwari', 'IT', 80000, '2020-07-11', 'Bangalore'),
(27, 'Tarun', 'Bansal', 'Finance', 66000, '2021-09-09', 'Chennai'),
(28, 'Vidya', 'Dixit', 'Sales', 48000, '2022-02-10', 'Pune'),
(29, 'Gaurav', 'Kulkarni', 'Marketing', 53000, '2020-05-23', 'Mumbai'),
(30, 'Jaya', 'Mistry', 'HR', 55000, '2019-09-10', 'Nagpur'),
(31, 'Ravi', 'Purohit', 'IT', 76000, '2021-01-07', 'Bangalore'),
(32, 'Ankit', 'Chavan', 'Operations', 61000, '2020-10-28', 'Mumbai'),
(33, 'Kajal', 'Gavande', 'Finance', 65000, '2022-04-01', 'Pune'),
(34, 'Farhan', 'Ansari', 'Sales', 47000, '2021-11-16', 'Mumbai'),
(35, 'Jatin', 'Rathod', 'Marketing', 54000, '2020-03-19', 'Chennai'),
(36, 'Leena', 'Kadam', 'HR', 56000, '2019-02-11', 'Pune'),
(37, 'Parth', 'Bhatt', 'IT', 81000, '2020-09-14', 'Delhi'),
(38, 'Asmita', 'Kamble', 'Finance', 68000, '2021-05-31', 'Mumbai'),
(39, 'Yogesh', 'Gaikwad', 'Operations', 62000, '2022-07-20', 'Nagpur'),
(40, 'Swati', 'Nair', 'Marketing', 52000, '2021-10-05', 'Chennai'),
(41, 'Omkar', 'Lokhande', 'IT', 79000, '2020-06-27', 'Bangalore'),
(42, 'Rashmi', 'Verma', 'HR', 54000, '2019-08-16', 'Delhi'),
(43, 'Sahil', 'Bora', 'Sales', 46000, '2021-04-07', 'Pune'),
(44, 'Monica', 'Rajput', 'Finance', 67000, '2020-12-18', 'Mumbai'),
(45, 'Vipul', 'Solanki', 'IT', 82000, '2018-11-14', 'Chennai'),
(46, 'Trupti', 'Bhise', 'Marketing', 51000, '2021-03-11', 'Pune'),
(47, 'Nilesh', 'Bendre', 'Operations', 63000, '2022-05-08', 'Mumbai'),
(48, 'Pooja', 'Salian', 'HR', 55000, '2020-09-21', 'Delhi'),
(49, 'Ashish', 'More', 'Sales', 48000, '2021-12-30', 'Mumbai'),
(50, 'Rekha', 'Shukla', 'Finance', 69000, '2022-03-18', 'Pune');

select * from employees;
SELECT * FROM employees WHERE department = 'Finance';
SELECT emp_id,first_name, salary from employees where salary > '50000';
SELECT DISTINCT department FROM employees;
Select * from employees join_date where join_date < '2020-01-01';
SELECT DISTINCT salary FROM employees where department='IT';

Select join_date from employees where year(join_date) < '2020';
SELECT Count(emp_id) as Total_Emp from employees;
SELECT max(salary) as Highest_salary from employees;
SELECT min(salary) as Low_salary from employees;

#Get Number of emp from each department
SELECT Count(distinct emp_id) as IT_emp from employees where department= 'IT' ;
SELECT Count(distinct emp_id) as HR_emp from employees where department= 'HR';
SELECT Count(distinct emp_id) as Sales_emp from employees where department= 'Sales';
#OR
SELECT department,Count(emp_id) as total_count from employees group by department order by total_count;

#Avg Salary 
SELECT department ,avg(salary) as Avg_salary from employees group by department order by Avg_salary;

Select * from employees join_date where join_date > '2021-01-01';

SELECT * from employees order by salary desc limit 5;
SELECT * from employees where salary between '50000' and '70000' order by salary ;
SELECT * from employees where first_name like 'A%';
SELECT * from employees where first_name like '%S';
SELECT * from employees where first_name like '%T%';
SELECT * from employees where first_name like '_A_';

SELECT sum(salary) as total_salary_expenses from employees;
select city,count(first_name) from employees group by city;

SELECT avg(salary) as Avg_salary_company from employees;
SELECT * from employees where salary > '59980';
#OR using sub query
SELECT * from employees where salary > (select avg(salary) from employees);

Select * from employees order by salary desc;
#or use special function
Select * ,rank()over(order by salary desc) as top_rank from employees;

select count(*) as total_count, sum(salary) as total_sal, avg(salary) as avg_sal, 
min(salary) as min_sal,
max(salary) as max_sal from employees;
select salary, count(*) as total_sal from employees group by salary having count(*)>1;

Select * from employees where department='sales';
SELECT * from employees order by salary desc limit 3 offset 3;
select max(salary) from employees where salary<
(select max(salary) from employees where salary<
(select max(salary) from employees where salary));	

use Vidu;