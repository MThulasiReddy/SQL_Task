use mysql_practice;

create table employee1(
id int primary key,
name varchar(50),
salary int
);
insert into employee1(id,name,salary)
values
(1001,'Thulasi',60000),
(1002,'Basava',20000);

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
INSERT INTO department (dept_id, dept_name)
VALUES
(1, 'IT'),
(2, 'HR');

ALTER TABLE employee1
ADD dept_id INT;
UPDATE employee1
SET dept_id = 1
WHERE id = 1001;
UPDATE employee1
SET dept_id = 2
WHERE id = 1002;

SELECT 
    department.dept_name,
    SUM(employee1.salary) AS total_salary
FROM department
INNER JOIN employee1
    ON department.dept_id = employee1.dept_id
GROUP BY department.dept_id, department.dept_name
HAVING SUM(employee1.salary) > 30000
ORDER BY total_salary DESC;

SELECT department.dept_name,
       SUM(employee1.salary) AS total_salary
FROM department
INNER JOIN employee1
    ON department.dept_id = employee1.dept_id
GROUP BY department.dept_id, department.dept_name
ORDER BY total_salary DESC;


SELECT * FROM employee1
WHERE salary > 30000;

select sum(salary) as total_salary from employee1;