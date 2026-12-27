
-- =====================================
-- SQL PROJECT: COLLEGE DATABASE
-- =====================================

CREATE DATABASE IF NOT EXISTS college_data;
USE college_data;

-- =====================================
-- 1. DEPARTMENT TABLE
-- =====================================

DROP TABLE IF EXISTS employee;
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS student;

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30),
    location VARCHAR(30)
);

INSERT INTO department VALUES
(1, 'IT', 'Pune'),
(2, 'HR', 'Mumbai'),
(3, 'Finance', 'Nashik'),
(5, 'Marketing', 'Delhi');

-- =====================================
-- 2. EMPLOYEE TABLE
-- =====================================

CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(30),
    salary INT,
    dept_id INT
);

INSERT INTO employee VALUES
(101, 'Ashwini', 25000, 1),
(102, 'Samiksha', 30000, 2),
(103, 'Yadnesh', 28000, 3),
(104, 'Vaishnavi', 35000, 1),
(105, 'Rahul', 22000, 4);

-- =====================================
-- 3. STUDENT TABLE
-- =====================================

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(30),
    phone_number VARCHAR(15),
    city VARCHAR(30),
    marks INT
);

INSERT INTO student VALUES
(101, 'ashwini', '7387753916', 'nashik', 96),
(102, 'samiksha', '7387753917', 'nashik', 95),
(103, 'yadnesh', '7387753918', 'nashik', 94),
(104, 'vaishnavi', '7387753919', 'nashik', 93);

-- =====================================
-- 4. DISPLAY TABLE RECORDS
-- =====================================

SELECT * FROM department;

SELECT * FROM employee;

SELECT * FROM student;

-- =====================================
-- 5. INNER JOIN
-- =====================================

SELECT employee.dept_id,
       employee.emp_name,
       department.dept_id,
       department.dept_name,
       department.location
FROM employee
INNER JOIN department
ON employee.dept_id = department.dept_id;

-- =====================================
-- 6. RIGHT JOIN
-- =====================================

SELECT employee.dept_id,
       employee.emp_name,
       department.dept_id,
       department.dept_name,
       department.location
FROM employee
RIGHT JOIN department
ON employee.dept_id = department.dept_id;

-- =====================================
-- 7. LEFT JOIN
-- =====================================

SELECT employee.dept_id,
       employee.emp_name,
       department.dept_id,
       department.dept_name,
       department.location
FROM employee
LEFT JOIN department
ON employee.dept_id = department.dept_id;
