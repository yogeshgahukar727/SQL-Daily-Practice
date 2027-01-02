
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: GROUP BY
-- DAY: 12
-- LEVEL: BASIC TO ADVANCED
-- DATABASE: MySQL 8.4
-- TOTAL QUESTIONS: 10
-- =====================================================

CREATE DATABASE IF NOT EXISTS sql_30_days;

USE sql_30_days;

-- STEP 1: CREATE EMPLOYEE TABLE

DROP TABLE IF EXISTS employee;

CREATE TABLE employee (
    employee_id INT,
    name VARCHAR(50),
    department VARCHAR(50),
    city VARCHAR(50),
    salary DECIMAL(10,2),
    gender VARCHAR(10)
);

-- STEP 2: INSERT DATA

INSERT INTO employee VALUES
(1, 'Rahul', 'IT', 'Pune', 30000, 'Male'),
(2, 'Amit', 'HR', 'Mumbai', 25000, 'Male'),
(3, 'Priya', 'IT', 'Pune', 40000, 'Female'),
(4, 'Sneha', 'Sales', 'Nagpur', 35000, 'Female'),
(5, 'Rohit', 'HR', 'Pune', 28000, 'Male'),
(6, 'Neha', 'Sales', 'Mumbai', 45000, 'Female'),
(7, 'Kiran', 'IT', 'Nagpur', 50000, 'Male'),
(8, 'Pooja', 'Finance', 'Pune', 32000, 'Female');


-- =====================================================
-- DAY 12: GROUP BY PRACTICE QUESTIONS
-- =====================================================


-- Question 1:
-- Display all unique departments using GROUP BY.

SELECT department
FROM employee
GROUP BY department;


-- Question 2:
-- Display total employees in each department.

SELECT
department,
COUNT(*) AS total_employees
FROM employee
GROUP BY department;


-- Question 3:
-- Display total salary of each department.

SELECT
department,
SUM(salary) AS total_salary
FROM employee
GROUP BY department;


-- Question 4:
-- Display average salary of each department.

SELECT
department,
AVG(salary) AS average_salary
FROM employee
GROUP BY department;


-- Question 5:
-- Display highest salary in each department.

SELECT
department,
MAX(salary) AS highest_salary
FROM employee
GROUP BY department;


-- Question 6:
-- Display lowest salary in each department.

SELECT
department,
MIN(salary) AS lowest_salary
FROM employee
GROUP BY department;


-- Question 7:
-- Display total employees in each city.

SELECT
city,
COUNT(*) AS total_employees
FROM employee
GROUP BY city;


-- Question 8:
-- Display total salary based on department and city.

SELECT
department,
city,
SUM(salary) AS total_salary
FROM employee
GROUP BY department, city;


-- Question 9:
-- Display total male and female employees in each department.

SELECT
department,
gender,
COUNT(*) AS total_employees
FROM employee
GROUP BY department, gender;


-- Question 10:
-- Display department-wise employee count and average salary,
-- sorted by average salary in descending order.

SELECT
department,
COUNT(*) AS total_employees,
AVG(salary) AS average_salary
FROM employee
GROUP BY department
ORDER BY average_salary DESC;


-- =====================================================
-- END OF DAY 12
-- =====================================================
