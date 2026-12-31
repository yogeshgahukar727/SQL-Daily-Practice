
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: MIN() AND MAX() FUNCTIONS
-- DAY: 10
-- LEVEL: BASIC TO ADVANCED
-- DATABASE: MySQL 8.0
-- TOTAL QUESTIONS: 10
-- =====================================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS sql_30_days;

USE sql_30_days;

-- STEP 2: CREATE EMPLOYEE TABLE

DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10,2)
);

-- STEP 3: INSERT SAMPLE DATA

INSERT INTO employee
(emp_id, name, department, city, salary)
VALUES
(1, 'Rahul', 'IT', 'Pune', 40000),
(2, 'Amit', 'HR', 'Nagpur', 35000),
(3, 'Priya', 'IT', 'Mumbai', 55000),
(4, 'Yogesh', 'Finance', 'Warud', 45000),
(5, 'Neha', 'HR', 'Pune', 30000),
(6, 'Raj', 'IT', 'Nagpur', 60000),
(7, 'Sneha', 'Finance', 'Mumbai', 50000),
(8, 'Kiran', 'HR', 'Warud', 40000),
(9, 'Ajay', 'IT', 'Pune', 65000),
(10, 'Pooja', 'Finance', 'Nagpur', 48000);

-- STEP 4: CHECK TABLE DATA

SELECT * FROM employee;

-- =====================================================
-- MIN() FUNCTION
-- =====================================================

-- Question 1:
-- Find the minimum salary from the employee table.

SELECT MIN(salary) AS minimum_salary
FROM employee;

-- Question 2:
-- Find the minimum salary in the IT department.

SELECT MIN(salary) AS minimum_IT_salary
FROM employee
WHERE department = 'IT';

-- Question 3:
-- Find the minimum salary of employees from Pune.

SELECT MIN(salary) AS minimum_Pune_salary
FROM employee
WHERE city = 'Pune';

-- =====================================================
-- MAX() FUNCTION
-- =====================================================

-- Question 4:
-- Find the maximum salary from the employee table.

SELECT MAX(salary) AS maximum_salary
FROM employee;

-- Question 5:
-- Find the maximum salary in the HR department.

SELECT MAX(salary) AS maximum_HR_salary
FROM employee
WHERE department = 'HR';

-- Question 6:
-- Find the maximum salary of employees from Nagpur.

SELECT MAX(salary) AS maximum_Nagpur_salary
FROM employee
WHERE city = 'Nagpur';

-- =====================================================
-- MIN() AND MAX() TOGETHER
-- =====================================================

-- Question 7:
-- Display minimum and maximum salary together.

SELECT
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee;

-- Question 8:
-- Find department-wise minimum and maximum salary.

SELECT
    department,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee
GROUP BY department;

-- Question 9:
-- Display departments where maximum salary is greater than 50000.

SELECT
    department,
    MAX(salary) AS maximum_salary
FROM employee
GROUP BY department
HAVING MAX(salary) > 50000;

-- Question 10:
-- Find the difference between maximum and minimum salary
-- in each department.

SELECT
    department,
    MAX(salary) AS maximum_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) - MIN(salary) AS salary_difference
FROM employee
GROUP BY department;

-- =====================================================
-- END OF DAY 10
-- TOPIC: MIN() AND MAX() FUNCTIONS
-- =====================================================
