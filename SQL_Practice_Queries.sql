
-- SQL Practice Queries
-- Beginner-level hands-on practice using MySQL

-- 1. Create a database
CREATE DATABASE StudentDB;

USE StudentDB;

-- 2. Create a Student table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    department VARCHAR(30),
    marks INT,
    city VARCHAR(30)
);

-- 3. Insert records
INSERT INTO Students VALUES
(1, 'Anusha', 'CSE', 90, 'Hyderabad'),
(2, 'Ravi', 'ECE', 85, 'Warangal'),
(3, 'Priya', 'CSE', 95, 'Hyderabad'),
(4, 'Kiran', 'IT', 78, 'Karimnagar'),
(5, 'Sneha', 'CSE', 88, 'Nizamabad');

-- 4. Display all students
SELECT * FROM Students;

-- 5. Select students with marks above 85
SELECT * FROM Students
WHERE marks > 85;

-- 6. Sort students by marks
SELECT * FROM Students
ORDER BY marks DESC;

-- 7. Update student marks
UPDATE Students
SET marks = 92
WHERE student_id = 1;

-- 8. Delete a record
DELETE FROM Students
WHERE student_id = 4;

-- 9. Count total students
SELECT COUNT(*) AS total_students
FROM Students;

-- 10. Find average marks
SELECT AVG(marks) AS average_marks
FROM Students;

-- 11. Group students by department
SELECT department, COUNT(*) AS student_count
FROM Students
GROUP BY department;

-- 12. Create a Department table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(30)
);

INSERT INTO Departments VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT');

-- 13. INNER JOIN
SELECT Students.student_name,
       Students.department,
       Departments.department_id
FROM Students
INNER JOIN Departments
ON Students.department = Departments.department_name;

-- 14. Find students using LIKE
SELECT * FROM Students
WHERE student_name LIKE 'A%';

-- 15. Find highest marks
SELECT MAX(marks) AS highest_marks
FROM Students;
