-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: DISTINCT
-- DAY: 02
-- LEVEL: BASIC TO ADVANCED
-- DATABASE: MySQL 8.0
-- TOTAL QUESTIONS: 10
-- =====================================================


-- STEP 1: CREATE DATABASE

CREATE DATABASE sql_30_days;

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
-- DAY 02: DISTINCT - 10 PRACTICE QUESTIONS
-- =====================================================


-- BASIC LEVEL


-- Q1. Display all unique departments.

SELECT DISTINCT department
FROM employee;


-- Q2. Display all unique cities.

SELECT DISTINCT city
FROM employee;


-- Q3. Display all unique genders.

SELECT DISTINCT gender
FROM employee;


-- INTERMEDIATE LEVEL


-- Q4. Display unique department and city combinations.

SELECT DISTINCT department, city
FROM employee;


-- Q5. Count the total number of unique departments.

SELECT COUNT(DISTINCT department) AS unique_departments
FROM employee;


-- Q6. Count the total number of unique cities.

SELECT COUNT(DISTINCT city) AS unique_cities
FROM employee;


-- ADVANCED LEVEL


-- Q7. Display unique department and salary combinations.

SELECT DISTINCT department, salary
FROM employee;


-- Q8. Display unique department and city combinations.

SELECT DISTINCT department, city
FROM employee;


-- INTERVIEW LEVEL


-- Q9. Count unique department and city combinations.

SELECT COUNT(*) AS unique_combinations
FROM (
    SELECT DISTINCT department, city
    FROM employee
) AS combinations;


-- Q10. Difference between DISTINCT and normal SELECT.

-- Query 1: Display unique departments.

SELECT DISTINCT department
FROM employee;


-- Query 2: Display all department records.

SELECT department
FROM employee;


-- END OF DAY 02
-- TOPIC COMPLETED: DISTINCT
