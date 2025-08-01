CREATE DATABASE student_db;
USE student_db;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    grade INT,
    attendance DECIMAL(5,2),
    subject VARCHAR(50),
    email VARCHAR(100)
);

INSERT INTO students (student_id, name, grade, attendance, subject, email) VALUES
(1, 'Alice', 85, 92.5, 'Math', 'alice@example.com'),
(2, 'Bob', 78, 88.0, 'Science', 'bob@example.com'),
(3, 'Charlie', 90, 95.0, 'English', NULL),
(4, 'David', 82, 91.0, 'Math', 'david@example.com'),
(5, 'Eva', 70, 85.5, 'History', 'eva@example.com'),
(6, 'Frank', 88, 93.0, 'Science', NULL),
(7, 'George', 60, 80.0, 'Math', 'george@example.com'),
(8, 'Amy', 91, 96.0, 'Biology', 'amy@example.com'),
(9, 'Ann', 84, 92.0, 'Science', 'ann@example.com'),
(10, 'Abe', 77, 89.5, 'Math', NULL);

SELECT name, grade 
FROM students 
WHERE grade > 80 AND attendance > 90;

SELECT DISTINCT subject 
FROM students;

SELECT * 
FROM students 
WHERE name LIKE 'A%';

SELECT * 
FROM students 
WHERE subject IN ('Math', 'Science');

SELECT * 
FROM students 
WHERE email IS NULL;

SELECT * 
FROM students 
ORDER BY grade DESC, name ASC;
