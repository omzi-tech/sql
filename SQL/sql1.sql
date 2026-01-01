-- Create Database
CREATE DATABASE IF NOT EXISTS practical_db;
USE practical_db;

-- Drop existing tables if they exist
DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS EmpDept;
DROP TABLE IF EXISTS EmpSalary;
DROP TABLE IF EXISTS Project;
DROP TABLE IF EXISTS Country;
DROP TABLE IF EXISTS ClientTable;
DROP TABLE IF EXISTS EmpProject;

-- Create Employee Table
CREATE TABLE Employee (
    Empid INT,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    ContactNo VARCHAR(50),
    EmailId VARCHAR(50),
    EmpHeadId INT
);

-- Insert Data into Employee Table
INSERT INTO Employee (Empid, EmpName, Department, ContactNo, EmailId, EmpHeadId) VALUES
(101, 'Isha', 'E-101', '1234567890', 'isha@gmail.com', 105),
(102, 'Priya', 'E-104', '1234567890', 'priya@yahoo.com', 103),
(103, 'Neha', 'E-101', '1234567890', 'neha@gmail.com', 101),
(104, 'Rahul', 'E-102', '1234567890', 'rahul@yahoo.com', 105),
(105, 'Abhishek', 'E-101', '1234567890', 'abhishek@gmail.com', 102);

-- Create EmpDept Table
CREATE TABLE EmpDept (
    DeptId VARCHAR(50),
    DeptName VARCHAR(50),
    Dept_off VARCHAR(50),
    DeptHead INT
);

-- Insert Data into EmpDept Table
INSERT INTO EmpDept (DeptId, DeptName, Dept_off, DeptHead) VALUES
('E-101', 'HR', 'Monday', 105),
('E-102', 'Development', 'Tuesday', 101),
('E-103', 'House Keeping', 'Saturday', 103),
('E-104', 'Sales', 'Sunday', 104),
('E-105', 'Purchase', 'Tuesday', 104);

-- Create EmpSalary Table
CREATE TABLE EmpSalary (
    EmpId INT,
    Salary DECIMAL(10, 2),
    IsPermanent VARCHAR(3)
);

-- Insert Data into EmpSalary Table
INSERT INTO EmpSalary (EmpId, Salary, IsPermanent) VALUES
(101, 2000, 'Yes'),
(102, 10000, 'Yes'),
(103, 5000, 'No'),
(104, 1900, 'Yes'),
(105, 2300, 'Yes');

-- Create Project Table
CREATE TABLE Project (
    ProjectId VARCHAR(50),
    Duration INT
);

-- Insert Data into Project Table
INSERT INTO Project (ProjectId, Duration) VALUES
('p-1', 23),
('p-2', 15),
('p-3', 45),
('p-4', 2),
('p-5', 30);

-- Create Country Table
CREATE TABLE Country (
    cid VARCHAR(50),
    cname VARCHAR(50)
);

-- Insert Data into Country Table
INSERT INTO Country (cid, cname) VALUES
('c-1', 'India'),
('c-2', 'USA'),
('c-3', 'China'),
('c-4', 'Pakistan'),
('c-5', 'Russia');

-- Create ClientTable
CREATE TABLE ClientTable (
    ClientId VARCHAR(50),
    ClientName VARCHAR(50),
    cid VARCHAR(50)
);

-- Insert Data into ClientTable
INSERT INTO ClientTable (ClientId, ClientName, cid) VALUES
('cl-1', 'ABC Group', 'c-1'),
('cl-2', 'PQR', 'c-1'),
('cl-3', 'XYZ', 'c-2'),
('cl-4', 'tech altum', 'c-3'),
('cl-5', 'mnp', 'c-5');

-- Create EmpProject Table
CREATE TABLE EmpProject (
    EmpId INT,
    ProjectId VARCHAR(50),
    ClientID VARCHAR(50),
    StartYear INT,
    EndYear INT
);

-- Insert Data into EmpProject Table
INSERT INTO EmpProject (EmpId, ProjectId, ClientID, StartYear, EndYear) VALUES
(101, 'p-1', 'cl-1', 2010, 2010),
(102, 'p-2', 'cl-2', 2010, 2012),
(103, 'p-1', 'cl-3', 2013, NULL),
(104, 'p-4', 'cl-1', 2014, 2015),
(105, 'p-4', 'cl-5', 2015, NULL);

-- Queries

-- Q1: Select the detail of the employee whose name starts with P.
SELECT * FROM Employee WHERE EmpName LIKE 'P%';

-- Q2: How many permanent candidates take salary more than 5000?
SELECT COUNT(*) AS PermanentCandidates FROM EmpSalary WHERE IsPermanent = 'Yes' AND Salary > 5000;

-- Q3: Select the detail of employees whose EmailId is in Gmail.
SELECT * FROM Employee WHERE EmailId LIKE '%@gmail.com';

-- Q4: Select the details of the employee who work either for department E-104 or E-102.
SELECT * FROM Employee WHERE Department IN ('E-104', 'E-102');

-- Q5: What is the department name for DeptID E-102?
SELECT DeptName FROM EmpDept WHERE DeptId = 'E-102';

-- Q6: What is the total salary that is paid to permanent employees?
SELECT SUM(Salary) AS TotalSalary FROM EmpSalary WHERE IsPermanent = 'Yes';

-- Q7: List the name of all employees whose name ends with a.
SELECT EmpName FROM Employee WHERE EmpName LIKE '%a';

-- Q8: List the number of departments of employees in each project.
SELECT ProjectId, COUNT(DISTINCT Department) AS DepartmentCount
FROM EmpProject
JOIN Employee ON EmpProject.EmpId = Employee.Empid
GROUP BY ProjectId;

-- Q9: How many projects started in the year 2010?
SELECT COUNT(*) AS ProjectsStartedIn2010 FROM EmpProject WHERE StartYear = 2010;

-- Q10: How many projects started and finished in the same year?
SELECT COUNT(*) AS ProjectsStartedAndFinishedSameYear
FROM EmpProject
WHERE StartYear = EndYear;

-- Q11: Select the name of the employee whose name's 3rd character is 'h'.
SELECT EmpName FROM Employee WHERE EmpName LIKE '__h%';
