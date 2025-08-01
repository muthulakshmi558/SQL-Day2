CREATE DATABASE course_catalog_db;

USE course_catalog_db;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    title VARCHAR(200),
    category VARCHAR(100),
    duration INT, -- duration in hours
    price DECIMAL(10,2),
    instructor VARCHAR(100),
    status VARCHAR(50)
);

INSERT INTO courses (course_id, title, category, duration, price, instructor, status) VALUES
(1, 'Data Science Bootcamp', 'Tech', 40, 999.00, 'Dr. Smith', 'Active'),
(2, 'Business Growth Strategies', 'Business', 30, 850.00, 'Mr. Kumar', 'Active'),
(3, 'Creative Writing', 'Arts', 25, 1200.00, 'Ms. Anita', 'Inactive'),
(4, 'Data Analytics with Python', 'Tech', 35, 950.00, 'Dr. Rao', 'Active'),
(5, 'Financial Management', 'Business', 20, 1100.00, NULL, 'Active'),
(6, 'Digital Marketing 101', 'Marketing', 18, 750.00, 'Mrs. Priya', 'Inactive'),
(7, 'Data Structures', 'Tech', 28, 890.00, 'Mr. Vikram', 'Active'),
(8, 'Photography Basics', 'Arts', 15, 650.00, NULL, 'Inactive'),
(9, 'Startup Fundamentals', 'Business', 22, 980.00, 'Dr. Khan', 'Active'),
(10, 'Machine Learning', 'Tech', 50, 1500.00, 'Dr. Smith', 'Active');

-- 5. Query: Active courses under ₹1000
SELECT title, category, price 
FROM courses 
WHERE status = 'Active' AND price < 1000;

-- 6. Query: DISTINCT instructors
SELECT DISTINCT instructor 
FROM courses;

-- 7. Query: Courses starting with "Data"
SELECT * 
FROM courses 
WHERE title LIKE 'Data%';

-- 8. Query: Courses in Tech or Business category
SELECT * 
FROM courses 
WHERE category IN ('Tech', 'Business');

-- 9. Query: Courses with NULL instructor
SELECT * 
FROM courses 
WHERE instructor IS NULL;

-- 10. Query: Sort by price DESC, duration ASC
SELECT * 
FROM courses 
ORDER BY price DESC, duration ASC;
