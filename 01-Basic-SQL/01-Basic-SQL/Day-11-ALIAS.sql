  
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: ALIAS (AS)
-- DAY: 11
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
-- DAY 11: ALIAS PRACTICE QUESTIONS
-- =====================================================

-- Question 1:
-- Display employee name as employee_name.

SELECT name AS employee_name
FROM employee;


-- Question 2:
-- Display salary as monthly_salary.

SELECT salary AS monthly_salary
FROM employee;


-- Question 3:
-- Display department as employee_department.

SELECT department AS employee_department
FROM employee;


-- Question 4:
-- Display employee name and city with aliases.

SELECT
name AS employee_name,
city AS employee_city
FROM employee;


-- Question 5:
-- Display salary as annual_salary.

SELECT salary * 12 AS annual_salary
FROM employee;


-- Question 6:
-- Display employee name and salary with meaningful aliases.

SELECT
name AS employee_name,
salary AS employee_salary
FROM employee;


-- Question 7:
-- Display department and total salary of each department.

SELECT
department AS department_name,
SUM(salary) AS total_salary
FROM employee
GROUP BY department;


-- Question 8:
-- Display department and average salary.

SELECT
department AS department_name,
AVG(salary) AS average_salary
FROM employee
GROUP BY department;


-- Question 9:
-- Display department and employee count.

SELECT
department AS department_name,
COUNT(*) AS total_employees
FROM employee
GROUP BY department;


-- Question 10:
-- Display employee name, department and salary
-- using meaningful aliases.

SELECT
name AS employee_name,
department AS employee_department,
salary AS monthly_salary
FROM employee;


-- =====================================================
-- END OF DAY 11
-- =====================================================
