            sql
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: ORDER BY
-- DAY: 04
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
-- DAY 04: ORDER BY - 10 PRACTICE QUESTIONS
-- =====================================================


-- BASIC LEVEL


-- Q1. Display all employees in ascending order of salary.

SELECT *
FROM employee
ORDER BY salary ASC;


-- Q2. Display all employees in descending order of salary.

SELECT *
FROM employee
ORDER BY salary DESC;


-- Q3. Display employee names in alphabetical order.

SELECT *
FROM employee
ORDER BY name ASC;


-- INTERMEDIATE LEVEL


-- Q4. Display employees in descending order of employee ID.

SELECT *
FROM employee
ORDER BY employee_id DESC;


-- Q5. Display employees in ascending order of department.

SELECT *
FROM employee
ORDER BY department ASC;


-- Q6. Display employees in ascending order of salary
-- and then ascending order of name.

SELECT *
FROM employee
ORDER BY salary ASC, name ASC;


-- ADVANCED LEVEL


-- Q7. Display employees with salary greater than 30000
-- and arrange them in descending order of salary.

SELECT *
FROM employee
WHERE salary > 30000
ORDER BY salary DESC;


-- Q8. Display employees working in IT department
-- and arrange them in ascending order of salary.

SELECT *
FROM employee
WHERE department = 'IT'
ORDER BY salary ASC;


-- INTERVIEW LEVEL


-- Q9. Display the top 3 highest-paid employees.

SELECT *
FROM employee
ORDER BY salary DESC
LIMIT 3;


-- Q10. Display the employee with the lowest salary.

SELECT *
FROM employee
ORDER BY salary ASC
LIMIT 1;


-- END OF DAY 04
-- TOPIC COMPLETED: ORDER BY
```
