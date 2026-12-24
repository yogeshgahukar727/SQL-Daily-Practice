```sql
-- =====================================================
-- SQL DAILY PRACTICE
-- TOPIC: WHERE CLAUSE
-- DAY: 03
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
-- DAY 03: WHERE CLAUSE - 10 PRACTICE QUESTIONS
-- =====================================================


-- BASIC LEVEL


-- Q1. Display all employees working in IT department.

SELECT *
FROM employee
WHERE department = 'IT';


-- Q2. Display employees who live in Pune.

SELECT *
FROM employee
WHERE city = 'Pune';


-- Q3. Display employees whose salary is greater than 40000.

SELECT *
FROM employee
WHERE salary > 40000;


-- INTERMEDIATE LEVEL


-- Q4. Display employees whose salary is less than or equal to 30000.

SELECT *
FROM employee
WHERE salary <= 30000;


-- Q5. Display employees working in HR department and living in Pune.

SELECT *
FROM employee
WHERE department = 'HR'
AND city = 'Pune';


-- Q6. Display employees working in IT department or HR department.

SELECT *
FROM employee
WHERE department = 'IT'
OR department = 'HR';


-- ADVANCED LEVEL


-- Q7. Display employees whose salary is between 30000 and 45000.

SELECT *
FROM employee
WHERE salary BETWEEN 30000 AND 45000;


-- Q8. Display employees who are not working in IT department.

SELECT *
FROM employee
WHERE department != 'IT';


-- INTERVIEW LEVEL


-- Q9. Display employees who live in Pune or Mumbai
-- and have salary greater than 30000.

SELECT *
FROM employee
WHERE city IN ('Pune', 'Mumbai')
AND salary > 30000;


-- Q10. Display employees whose department is not HR
-- and whose salary is greater than or equal to 35000.

SELECT *
FROM employee
WHERE department <> 'HR'
AND salary >= 35000;


-- END OF DAY 03
-- TOPIC COMPLETED: WHERE CLAUSE
```
