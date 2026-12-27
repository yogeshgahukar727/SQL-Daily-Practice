-- =====================================================
-- DAY 06: AGGREGATE FUNCTIONS
-- =====================================================

-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: AGGREGATE FUNCTIONS
-- DAY: 06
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
    employee_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    city VARCHAR(50),
    salary INT,
    gender VARCHAR(10)
);


-- STEP 3: INSERT SAMPLE DATA

INSERT INTO employee
(employee_id, name, department, city, salary, gender)
VALUES
(1, 'Rahul', 'IT', 'Pune', 45000, 'Male'),
(2, 'Amit', 'HR', 'Mumbai', 30000, 'Male'),
(3, 'Priya', 'IT', 'Pune', 50000, 'Female'),
(4, 'Sneha', 'Finance', 'Nagpur', 35000, 'Female'),
(5, 'Rohit', 'Sales', 'Mumbai', 28000, 'Male'),
(6, 'Pooja', 'HR', 'Pune', 32000, 'Female'),
(7, 'Vikas', 'IT', 'Nagpur', 45000, 'Male'),
(8, 'Neha', 'Finance', 'Pune', 40000, 'Female'),
(9, 'Karan', 'Sales', 'Amravati', 28000, 'Male'),
(10, 'Anjali', 'IT', 'Mumbai', 55000, 'Female'),
(11, 'Suresh', 'HR', 'Nagpur', 30000, 'Male'),
(12, 'Kavita', 'Sales', 'Pune', 35000, 'Female');


-- STEP 4: CHECK EMPLOYEE DATA

SELECT *
FROM employee;


-- =====================================================
-- DAY 06: AGGREGATE FUNCTIONS
-- =====================================================


-- BASIC LEVEL


-- Q1. Count the total number of employees.

SELECT COUNT(*) AS total_employees
FROM employee;


-- Q2. Calculate the total salary of all employees.

SELECT SUM(salary) AS total_salary
FROM employee;


-- Q3. Calculate the average salary of all employees.

SELECT AVG(salary) AS average_salary
FROM employee;


-- Q4. Find the highest salary.

SELECT MAX(salary) AS highest_salary
FROM employee;


-- Q5. Find the lowest salary.

SELECT MIN(salary) AS lowest_salary
FROM employee;


-- INTERMEDIATE LEVEL


-- Q6. Count the total employees working in IT department.

SELECT COUNT(*) AS total_IT_employees
FROM employee
WHERE department = 'IT';


-- Q7. Calculate the total salary of HR department employees.

SELECT SUM(salary) AS HR_total_salary
FROM employee
WHERE department = 'HR';


-- Q8. Find the average salary of employees working in Pune.

SELECT AVG(salary) AS Pune_average_salary
FROM employee
WHERE city = 'Pune';


-- ADVANCED LEVEL


-- Q9. Find the highest salary in IT department.

SELECT MAX(salary) AS IT_highest_salary
FROM employee
WHERE department = 'IT';


-- Q10. Display total employees, total salary,
-- average salary, minimum salary and maximum salary
-- in Finance department.

SELECT
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS minimum_salary,
    MAX(salary) AS maximum_salary
FROM employee
WHERE department = 'Finance';


-- =====================================================
-- END OF DAY 06
-- TOPIC COMPLETED: AGGREGATE FUNCTIONS
-- =====================================================
