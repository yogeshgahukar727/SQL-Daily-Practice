
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: COUNT() FUNCTION
-- DAY: 07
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
-- DAY 07: COUNT() FUNCTION
-- =====================================================


-- BASIC LEVEL


-- Q1. Count the total number of employees.

SELECT COUNT(*) AS total_employees
FROM employee;


-- Q2. Count the total employee names.

SELECT COUNT(name) AS total_names
FROM employee;


-- Q3. Count the total employee IDs.

SELECT COUNT(employee_id) AS total_employee_ids
FROM employee;


-- INTERMEDIATE LEVEL


-- Q4. Count the total employees working in IT department.

SELECT COUNT(*) AS total_IT_employees
FROM employee
WHERE department = 'IT';


-- Q5. Count the total employees working in Pune.

SELECT COUNT(*) AS total_Pune_employees
FROM employee
WHERE city = 'Pune';


-- Q6. Count the total male employees.

SELECT COUNT(*) AS total_male_employees
FROM employee
WHERE gender = 'Male';


-- Q7. Count the total female employees.

SELECT COUNT(*) AS total_female_employees
FROM employee
WHERE gender = 'Female';


-- ADVANCED LEVEL


-- Q8. Count the number of unique departments.

SELECT COUNT(DISTINCT department) AS total_departments
FROM employee;


-- Q9. Count the number of unique cities.

SELECT COUNT(DISTINCT city) AS total_cities
FROM employee;


-- Q10. Count employees department-wise.

SELECT
    department,
    COUNT(*) AS total_employees
FROM employee
GROUP BY department;


-- =====================================================
-- END OF DAY 07
-- TOPIC COMPLETED: COUNT() FUNCTION
-- =====================================================
