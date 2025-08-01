-- 1. Create the database
CREATE DATABASE school_enrollment_db;

-- 2. Use the database
USE school_enrollment_db;

-- 3. Create the subject_enrollments table
CREATE TABLE subject_enrollments (
    enroll_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    subject VARCHAR(50),
    grade INT,
    status VARCHAR(20)
);

-- 4. Insert sample data
INSERT INTO subject_enrollments (enroll_id, student_name, subject, grade, status) VALUES
(1, 'Karan Mehta', 'Math', 85, 'Completed'),
(2, 'Anjali Sharma', 'English', 90, NULL),
(3, 'Rahul Kumar', 'Science', 75, 'Ongoing'),
(4, 'Priya Das', 'Math', 78, NULL),
(5, 'Kiran Rao', 'English', 82, 'Completed'),
(6, 'Arjun Verma', 'History', 88, 'Completed'),
(7, 'Kavya Iyer', 'Math', 91, NULL);

-- 5. Filter students with grades >= 80 in Math or English
SELECT *
FROM subject_enrollments
WHERE grade >= 80 AND subject IN ('Math', 'English');

-- 6. LIKE search on student_name (names starting with 'K')
SELECT *
FROM subject_enrollments
WHERE student_name LIKE 'K%';

-- 7. NULL check for status
SELECT *
FROM subject_enrollments
WHERE status IS NULL;

-- 8. List all distinct subjects
SELECT DISTINCT subject
FROM subject_enrollments;

-- 9. Sort all records by grade DESC
SELECT *
FROM subject_enrollments
ORDER BY grade DESC;
