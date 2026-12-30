
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: AVG() FUNCTION
-- DAY: 09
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


-- STEP 4: PRACTICE QUESTIONS

-- Q1. Calculate the average salary of all employees.


-- Q2. Calculate the average salary of IT department employees.


-- Q3. Calculate the average salary of HR department employees.


-- Q4. Calculate the average salary of employees from Pune.


-- Q5. Calculate the average salary of employees
--     whose salary is greater than 40000.


-- Q6. Calculate the average salary department-wise.


-- Q7. Calculate the average salary city-wise.


-- Q8. Display departments having average salary
--     greater than 45000.


-- Q9. Calculate the average salary of IT employees
--     from Pune.


-- Q10. Display department-wise average salary
--      in descending order.


-- =====================================================
-- END OF DAY 09
-- =====================================================
