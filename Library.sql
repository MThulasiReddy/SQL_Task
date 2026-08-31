CREATE DATABASE LibraryDB;

USE LibraryDB;

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    available BOOLEAN
);

CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    join_date DATE
);

CREATE TABLE Borrowing (
    borrow_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

show databases;

CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100),
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    Joining_Date DATE,
    Email VARCHAR(100)
);




-- Create database
CREATE DATABASE CollegeManagement;

-- Use database
USE CollegeManagement;

-- Create Students table
CREATE TABLE Students (
    Student_ID INT UNSIGNED PRIMARY KEY,
    Student_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL UNIQUE,
    Age INT UNSIGNED NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Year INT UNSIGNED NOT NULL,
    CGPA DECIMAL(3,2) UNSIGNED NOT NULL
);


-- Insert 10 students
INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(101, 'Thulasi', 'thulasi@gmail.com', '9876543210', 20, 'CSE', 2, 8.75),
(102, 'Basava', 'basava@gmail.com', '9876543211', 21, 'ECE', 3, 7.80),
(103, 'Rahul', 'rahul@gmail.com', '9876543212', 20, 'CSE', 2, 9.10),
(104, 'Priya', 'priya@gmail.com', '9876543213', 22, 'EEE', 4, 8.20),
(105, 'Kiran', 'kiran@gmail.com', '9876543214', 19, 'CSE', 1, 7.50),
(106, 'Anjali', 'anjali@gmail.com', '9876543215', 21, 'MECH', 3, 8.60),
(107, 'Ravi', 'ravi@gmail.com', '9876543216', 22, 'CIVIL', 4, 7.90),
(108, 'Sneha', 'sneha@gmail.com', '9876543217', 20, 'CSE', 2, 9.25),
(109, 'Arjun', 'arjun@gmail.com', '9876543218', 21, 'ECE', 3, 8.40),
(110, 'Divya', 'divya@gmail.com', '9876543219', 19, 'CSE', 1, 8.95);


-- 1. Display all students
SELECT * FROM Students;


-- 2. Display students from CSE department
SELECT * 
FROM Students
WHERE Department = 'CSE';


-- 3. Display students with CGPA greater than 8
SELECT * 
FROM Students
WHERE CGPA > 8;


-- 4. Display students whose age is above 20
SELECT * 
FROM Students
WHERE Age > 20;


-- 5. Try inserting a duplicate Student ID
INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(101, 'Test Student', 'test@gmail.com', '9876500000', 20, 'CSE', 2, 8.00);


-- 6. Try inserting a duplicate Email
INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(111, 'Test Student', 'thulasi@gmail.com', '9876500000', 20, 'CSE', 2, 8.00);


-- 7. Try inserting a NULL student name
INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(112, NULL, 'nulltest@gmail.com', '9876500001', 20, 'CSE', 2, 8.00);


-- 8. Try inserting a negative age
INSERT INTO Students
(Student_ID, Student_Name, Email, Phone, Age, Department, Year, CGPA)
VALUES
(113, 'Negative Age', 'negative@gmail.com', '9876500002', -5, 'CSE', 2, 8.00);


-- 9. Add a new column Address
ALTER TABLE Students
ADD Address VARCHAR(200);


-- 10. Describe the table
DESC Students;