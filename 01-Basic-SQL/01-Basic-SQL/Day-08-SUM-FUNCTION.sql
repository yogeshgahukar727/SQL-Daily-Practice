
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: SUM() FUNCTION
-- DAY: 08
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
-- DAY 08: SUM() FUNCTION
-- =====================================================


-- BASIC LEVEL


-- Q1. Calculate the total salary of all employees.

SELECT SUM(salary) AS total_salary
FROM employee;


-- Q2. Calculate the total salary of male employees.

SELECT SUM(salary) AS male_total_salary
FROM employee
WHERE gender = 'Male';


-- Q3. Calculate the total salary of female employees.

SELECT SUM(salary) AS female_total_salary
FROM employee
WHERE gender = 'Female';


-- INTERMEDIATE LEVEL


-- Q4. Calculate the total salary of IT department employees.

SELECT SUM(salary) AS IT_total_salary
FROM employee
WHERE department = 'IT';


-- Q5. Calculate the total salary of HR department employees.

SELECT SUM(salary) AS HR_total_salary
FROM employee
WHERE department = 'HR';


-- Q6. Calculate the total salary of employees working in Pune.

SELECT SUM(salary) AS Pune_total_salary
FROM employee
WHERE city = 'Pune';


-- Q7. Calculate the total salary of employees
-- whose salary is greater than 35000.

SELECT SUM(salary) AS total_salary
FROM employee
WHERE salary > 35000;


-- ADVANCED LEVEL


-- Q8. Calculate the total salary of IT and HR department employees.

SELECT SUM(salary) AS IT_HR_total_salary
FROM employee
WHERE department IN ('IT', 'HR');


-- Q9. Calculate the total salary of employees
-- whose salary is between 30000 and 45000.

SELECT SUM(salary) AS salary_between_30000_45000
FROM employee
WHERE salary BETWEEN 30000 AND 45000;


-- Q10. Display department-wise total salary.

SELECT
    department,
    SUM(salary) AS department_total_salary
FROM employee
GROUP BY department;


-- =====================================================
-- END OF DAY 08
-- TOPIC COMPLETED: SUM() FUNCTION
-- =====================================================
