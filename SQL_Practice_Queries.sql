-- Sample SQL Practice Queries
CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary DECIMAL(10,2),
    City VARCHAR(30),
    ManagerID INT
);

INSERT INTO Employees VALUES
(1,'Alice','HR',45000,'Hyderabad',NULL),
(2,'Bob','IT',60000,'Bengaluru',5),
(3,'Charlie','IT',75000,'Hyderabad',5),
(4,'David','Sales',50000,'Chennai',6),
(5,'Eva','IT',90000,'Bengaluru',NULL),
(6,'Frank','Sales',85000,'Chennai',NULL);

-- SELECT
SELECT * FROM Employees;

-- WHERE
SELECT * FROM Employees WHERE Salary > 60000;

-- ORDER BY
SELECT * FROM Employees ORDER BY Salary DESC;

-- AGGREGATE FUNCTIONS
SELECT COUNT(*) AS TotalEmployees,
AVG(Salary) AS AvgSalary,
MAX(Salary) AS HighestSalary,
MIN(Salary) AS LowestSalary
FROM Employees;

-- GROUP BY
SELECT Department, COUNT(*) AS EmployeesCount, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department;

-- SELF JOIN
SELECT e.EmpName AS Employee, m.EmpName AS Manager
FROM Employees e
LEFT JOIN Employees m
ON e.ManagerID = m.EmpID;

-- SUBQUERY
SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);

-- VIEW
CREATE VIEW HighSalaryEmployees AS
SELECT EmpID, EmpName, Salary
FROM Employees
WHERE Salary > 70000;

SELECT * FROM HighSalaryEmployees;
