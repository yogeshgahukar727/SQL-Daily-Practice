             Sql
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: LIMIT
-- DAY: 05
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
-- DAY 05: LIMIT - 10 PRACTICE QUESTIONS
-- =====================================================


-- BASIC LEVEL


-- Q1. Display the first 5 employees.

SELECT *
FROM employee
LIMIT 5;


-- Q2. Display the first 10 employees.

SELECT *
FROM employee
LIMIT 10;


-- Q3. Display the first 3 employees with only
-- their names and salaries.

SELECT name, salary
FROM employee
LIMIT 3;


-- INTERMEDIATE LEVEL


-- Q4. Display the top 3 highest-paid employees.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 3;


-- Q5. Display the employee with the lowest salary.

SELECT *
FROM employee
ORDER BY salary ASC
LIMIT 1;


-- Q6. Display the first 5 employees working
-- in the IT department.

SELECT *
FROM employee
WHERE department = 'IT'
LIMIT 5;


-- Q7. Display the top 5 highest-paid employees
-- with their names and salaries.

SELECT name, salary
FROM employee
ORDER BY salary DESC
LIMIT 5;


-- ADVANCED LEVEL


-- Q8. Display the employee with the second-highest
-- salary.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 1;


-- Q9. Display the employee with the third-highest
-- salary.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- INTERVIEW LEVEL


-- Q10. Display the second and third highest-paid
-- employees.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 2 OFFSET 1;


-- END OF DAY 05
-- TOPIC COMPLETED: LIMIT
```
