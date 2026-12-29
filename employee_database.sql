-- =====================================================================
-- Data Analytics - Module 3 : MySQL Assignment 1
-- DDL Commands and Constraints - Employee Database
-- Prepared by : Oviya
-- Requires    : MySQL 8.0.16 or later (CHECK and DEFAULT (CURRENT_DATE))
-- =====================================================================

-- =====================================================================
-- PART A : DDL COMMANDS
-- =====================================================================

-- STEP 1: CREATE the database
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- STEP 2: CREATE the three tables with relationships
USE employee;

CREATE TABLE Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id   INT PRIMARY KEY,
    location_name VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id   INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender        ENUM('M','F'),
    age           INT,
    hire_date     DATE,
    designation   VARCHAR(100),
    salary        DECIMAL(10,2),
    department_id INT,
    location_id   INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id)   REFERENCES Location(location_id)
);

-- STEP 3: ALTER - add the email column and widen designation
USE employee;
ALTER TABLE Employees ADD COLUMN email VARCHAR(100);
ALTER TABLE Employees MODIFY COLUMN designation VARCHAR(255);
DESCRIBE Employees;

-- STEP 4: ALTER - drop age and rename hire_date
USE employee;
ALTER TABLE Employees DROP COLUMN age;
ALTER TABLE Employees RENAME COLUMN hire_date TO date_of_joining;
DESCRIBE Employees;

-- STEP 5: RENAME the tables
USE employee;
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
SHOW TABLES;

-- STEP 6: TRUNCATE the Employees table (one row added first to show the effect)
USE employee;
INSERT INTO Employees (employee_id, employee_name, gender) VALUES (1, 'Sample', 'F');
SELECT COUNT(*) AS rows_before FROM Employees;
TRUNCATE TABLE Employees;
SELECT COUNT(*) AS rows_after FROM Employees;

-- STEP 7: DROP the Employees table and then the database
USE employee;
DROP TABLE Employees;
SHOW TABLES;
DROP DATABASE employee;
SHOW DATABASES LIKE 'employee';

-- =====================================================================
-- PART B : CONSTRAINTS
-- =====================================================================

-- STEP 8: Recreate the database with departments and locations
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

CREATE TABLE departments (
    department_id   INT          PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE locations (
    location_id   INT         AUTO_INCREMENT PRIMARY KEY,
    location_name VARCHAR(30) NOT NULL UNIQUE
);

-- STEP 9: Create the employees table with all constraints
USE employee;

CREATE TABLE employees (
    employee_id   INT            PRIMARY KEY,
    employee_name VARCHAR(50)    NOT NULL,
    gender        ENUM('M','F'),
    age           INT            NOT NULL CHECK (age >= 18),
    hire_date     DATE           NOT NULL DEFAULT (CURRENT_DATE),
    designation   VARCHAR(100),
    salary        DECIMAL(10,2),
    department_id INT,
    location_id   INT,
    CONSTRAINT fk_emp_department FOREIGN KEY (department_id)
        REFERENCES departments(department_id),
    CONSTRAINT fk_emp_location FOREIGN KEY (location_id)
        REFERENCES locations(location_id)
);

-- STEP 10: Verify the structure and constraints
USE employee;
DESCRIBE employees;
SELECT table_name, constraint_name, constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'employee'
ORDER BY table_name, constraint_type;

-- =====================================================================
-- PART C : ADDITIONAL (sample data, joins and analytical queries)
-- =====================================================================

-- STEP 11: Insert sample data
USE employee;
INSERT INTO departments VALUES (1, 'HR'), (2, 'Finance'), (3, 'IT'), (4, 'Sales');
INSERT INTO locations (location_name) VALUES ('Chennai'), ('Bengaluru'), ('Hyderabad');
INSERT INTO employees
    (employee_id, employee_name, gender, age, hire_date, designation, salary, department_id, location_id)
VALUES
    (101, 'Anitha',  'F', 28, '2022-03-14', 'HR Executive',    42000, 1, 1),
    (102, 'Karthik', 'M', 31, '2021-07-01', 'Accountant',      51000, 2, 1),
    (103, 'Priya',   'F', 26, '2023-01-09', 'Data Analyst',    58000, 3, 2),
    (104, 'Rahul',   'M', 35, '2019-11-25', 'Developer',       75000, 3, 2),
    (105, 'Sneha',   'F', 29, '2022-08-16', 'Sales Executive', 39000, 4, 3),
    (106, 'Vijay',   'M', 40, '2018-05-02', 'Sales Manager',   82000, 4, 1);

-- STEP 12: Join the three tables
USE employee;
SELECT e.employee_id, e.employee_name, e.designation, e.salary,
       d.department_name, l.location_name
FROM employees e
JOIN departments d ON d.department_id = e.department_id
JOIN locations   l ON l.location_id   = e.location_id
ORDER BY e.employee_id;

-- STEP 13: Analytical queries 1 and 2
USE employee;
-- 1. Number of employees in each department
SELECT d.department_name, COUNT(e.employee_id) AS employees
FROM departments d LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_name;
-- 2. Average salary in each location
SELECT l.location_name, ROUND(AVG(e.salary), 2) AS avg_salary
FROM locations l JOIN employees e ON e.location_id = l.location_id
GROUP BY l.location_name;

-- STEP 14: Analytical queries 3 to 5
USE employee;
-- 3. Highest paid employee
SELECT employee_name, salary FROM employees ORDER BY salary DESC LIMIT 1;
-- 4. Total salary and headcount by gender
SELECT gender, COUNT(*) AS employees, SUM(salary) AS total_salary
FROM employees GROUP BY gender;
-- 5. Employees earning more than the company average
SELECT employee_name, salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;
