CREATE TABLE Studentss (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Department_ID INT
);

CREATE TABLE Departmentss (
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR(50)
);

INSERT INTO Studentss (Student_ID, Student_Name, Department_ID)
VALUES
(101, 'Rahul', 10),
(102, 'Priya', 20),
(103, 'Ravi', 10),
(104, 'Anu', 30),
(105, 'Kiran', NULL);

INSERT INTO Departmentss (Department_ID, Department_Name)
VALUES
(10, 'CSE'),
(20, 'ECE'),
(30, 'EEE'),
(40, 'MECH');


SELECT 
    Studentss.Student_ID,
    Studentss.Student_Name,
    Departmentss.Department_Name
FROM Studentss
INNER JOIN Departmentss
ON Studentss.Department_ID = Departmentss.Department_ID;



-- Create Employees table
CREATE TABLE Employees (
    Employee_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(50),
    Manager_ID INT
);

-- Insert records
INSERT INTO Employees (Employee_ID, Employee_Name, Manager_ID)
VALUES
(1, 'Arun', NULL),
(2, 'Ravi', 1),
(3, 'Priya', 1),
(4, 'Kiran', 2);

SELECT 
    E.Employee_Name AS 'Employee Name',
    M.Employee_Name AS 'Manager Name'
FROM Employees E
LEFT JOIN Employees M
ON E.Manager_ID = M.Employee_ID;