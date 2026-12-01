-- SQL PROGRAM: FIVE TYPES OF JOINS

CREATE DATABASE IF NOT EXISTS five_joins_practice;
USE five_joins_practice;

DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- 1. Create tables
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    department_id INT NULL
);

-- 2. Insert sample records
INSERT INTO departments VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Artificial Intelligence'),
(4, 'Mechanical');

INSERT INTO students VALUES
(101, 'Arun', 1),
(102, 'Bala', 2),
(103, 'Charan', 1),
(104, 'Divya', 3),
(105, 'Ezhil', NULL);

-- 3. INNER JOIN
SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
INNER JOIN departments
    ON students.department_id = departments.department_id;

-- 4. LEFT OUTER JOIN (LEFT JOIN)

SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
LEFT JOIN departments
    ON students.department_id = departments.department_id;

-- 5. RIGHT OUTER JOIN (RIGHT JOIN)

SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
RIGHT JOIN departments
    ON students.department_id = departments.department_id;

-- 6. FULL OUTER JOIN

SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
LEFT JOIN departments
    ON students.department_id = departments.department_id

UNION

SELECT
    students.student_id,
    students.student_name,
    departments.department_name
FROM students
RIGHT JOIN departments
    ON students.department_id = departments.department_id;

-- 7. CROSS JOIN

SELECT
    students.student_name,
    departments.department_name
FROM students
CROSS JOIN departments;

-- END
