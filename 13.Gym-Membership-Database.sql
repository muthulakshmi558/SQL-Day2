-- 1. Create the database
CREATE DATABASE gym_db;

-- 2. Use the database
USE gym_db;

-- 3. Create the members table
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    plan_type VARCHAR(50),
    start_date DATE,
    status VARCHAR(50)
);

-- 4. Insert sample data
INSERT INTO members (member_id, name, age, plan_type, start_date, status) VALUES
(1, 'Suresh', 25, 'Monthly', '2024-06-01', 'Active'),
(2, 'Priya', 32, 'Annual', '2024-01-15', 'Inactive'),
(3, 'Kumar', 45, 'Quarterly', '2023-11-10', 'Active'),
(4, 'Sneha', 28, 'Monthly', '2024-05-20', 'Active'),
(5, 'Arjun', 19, 'Annual', '2024-07-01', NULL),
(6, 'Sakthi', 35, 'Monthly', '2024-03-03', 'Active'),
(7, 'Mani', 41, 'Quarterly', '2024-02-25', 'Inactive'),
(8, 'Shalini', 22, 'Annual', '2024-06-18', NULL),
(9, 'Divya', 30, 'Half-Yearly', '2024-04-01', 'Active'),
(10, 'Steve', 39, 'Monthly', '2024-07-10', 'Active');

-- 5. Query: Active members aged between 20 and 40
SELECT name, age, plan_type 
FROM members 
WHERE status = 'Active' AND age BETWEEN 20 AND 40;

-- 6. Query: DISTINCT plan types
SELECT DISTINCT plan_type 
FROM members;

-- 7. Query: Names starting with 'S'
SELECT * 
FROM members 
WHERE name LIKE 'S%';

-- 8. Query: Members with NULL status
SELECT * 
FROM members 
WHERE status IS NULL;

-- 9. Query: Sort by age ASC, name ASC
SELECT * 
FROM members 
ORDER BY age ASC, name ASC;
