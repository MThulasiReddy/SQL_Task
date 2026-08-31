CREATE DATABASE CollegeDB;

USE CollegeDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    marks INT
);

INSERT INTO Students (student_id, name, age, department, marks)
VALUES
(101, 'Thulasi', 20, 'CSE', 85),
(102, 'Basava', 21, 'ECE', 78),
(103, 'Rahul', 20, 'CSE', 92),
(104, 'Priya', 19, 'EEE', 88),
(105, 'Kiran', 21, 'MECH', 75);

SELECT * FROM Students;