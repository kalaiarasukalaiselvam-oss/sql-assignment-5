create database employee;
use employee;

create table employee (
empid int,
empname varchar(30),
department varchar(20),
salary int
);
insert into employee values
(101,'vinoth','hr',30000),
(102,'ravi','hr',40000),
(103,'santhos','it',50000),
(104,'dhivya','it',60000),
(105,'muthu','finance',45000);
select * from employee;

select empname,department, salary
from employee e1
where salary >(
select avg(salary)
from employee e2
where e2. department = e1.department
);