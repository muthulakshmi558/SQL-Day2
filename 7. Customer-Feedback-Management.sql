-- 1. Create the database
CREATE DATABASE customer_feedback_db;
USE customer_feedback_db;

-- 2. Create the feedback table
CREATE TABLE feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    rating INT,
    comment TEXT,
    product VARCHAR(100),
    submitted_date DATE
);

-- 3. Sample data insertion (optional, for testing)
INSERT INTO feedback (customer_name, rating, comment, product, submitted_date) VALUES
('Raj', 5, 'Excellent product!', 'Smartphone', CURDATE() - INTERVAL 2 DAY),
('Meena', 3, 'Battery life is short.', 'Smartphone', CURDATE() - INTERVAL 10 DAY),
('Vijay', 4, NULL, 'Laptop', CURDATE() - INTERVAL 5 DAY),
('Anu', 5, 'Very fast and reliable', 'Smartphone', CURDATE() - INTERVAL 1 DAY),
('Karthik', 2, 'Very slow performance', 'Tablet', CURDATE() - INTERVAL 20 DAY),
('Priya', 4, 'Bit slow sometimes', 'Smartphone', CURDATE() - INTERVAL 15 DAY),
('Devi', 5, 'Amazing speed!', 'Smartphone', CURDATE() - INTERVAL 3 DAY),
('Arun', 3, NULL, 'Smartwatch', CURDATE() - INTERVAL 35 DAY);

-- 4. Retrieve feedback with rating >= 4 for product "Smartphone"
SELECT customer_name, rating, comment
FROM feedback
WHERE product = 'Smartphone' AND rating >= 4;

-- 5. Find comments with the word "slow"
SELECT customer_name, rating, comment
FROM feedback
WHERE comment LIKE '%slow%';

-- 6. Feedback submitted within last 30 days
SELECT *
FROM feedback
WHERE submitted_date BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE();

-- 7. Identify feedback with NULL comments
SELECT *
FROM feedback
WHERE comment IS NULL;

-- 8. List distinct reviewed products
SELECT DISTINCT product
FROM feedback;

-- 9. Sort feedback by rating DESC, then submitted_date DESC
SELECT *
FROM feedback
ORDER BY rating DESC, submitted_date DESC;
