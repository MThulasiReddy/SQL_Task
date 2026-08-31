use mysql_practice;
create table emp_sal(
    empID int primary key,
    empName varchar(50),
    dept varchar(50),
    salary int
);

insert into emp_sal
values
(1,'Thulasi Reddy','CSE',60000),
(2,'Basava','IT',23440),
(3,'Alice','CSE',20000),
(4,'Diana','HR',43000);

select count(*) from emp_sal
where salary > 40000;

select dept, sum(salary) as total_salary
from emp_sal
group by dept;

select dept, max(salary) as max_salary, min(salary) as min_salary
from emp_sal
group by dept;