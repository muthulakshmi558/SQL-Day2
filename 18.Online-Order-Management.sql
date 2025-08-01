-- Create the order_management_db database
CREATE DATABASE order_management_db;
USE order_management_db;

-- Create the orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    total DECIMAL(10,2),
    order_date DATE,
    status VARCHAR(20),
    address VARCHAR(200)
);

-- Insert sample data
INSERT INTO orders (customer_name, total, order_date, status, address) VALUES
('Rahul Mehta', 1500.00, CURDATE() - INTERVAL 2 DAY, 'Shipped', 'Mumbai'),
('Anita Rao', 2100.00, CURDATE() - INTERVAL 10 DAY, 'Delivered', 'Chennai'),
('Ramesh Kumar', 800.00, CURDATE() - INTERVAL 1 DAY, NULL, 'Bangalore'),
('Suresh Iyer', 1200.00, CURDATE() - INTERVAL 5 DAY, 'Pending', 'Hyderabad'),
('Rajiv Singh', 3000.00, CURDATE() - INTERVAL 3 DAY, 'Shipped', 'Delhi'),
('Kavita Shah', 950.00, CURDATE() - INTERVAL 8 DAY, NULL, 'Pune'),
('Ritika Jain', 2500.00, CURDATE() - INTERVAL 6 DAY, 'Delivered', 'Ahmedabad'),
('Deepak Verma', 1800.00, CURDATE() - INTERVAL 0 DAY, 'Processing', 'Kolkata'),
('Rohan Joshi', 1100.00, CURDATE() - INTERVAL 7 DAY, NULL, 'Delhi'),
('Neha Kapoor', 1400.00, CURDATE() - INTERVAL 4 DAY, 'Shipped', 'Mumbai');

-- 1. Retrieve orders from the last 7 days
SELECT * FROM orders
WHERE order_date >= CURDATE() - INTERVAL 7 DAY;

-- 2. Customer names starting with "R"
SELECT * FROM orders
WHERE customer_name LIKE 'R%';

-- 3. Orders with NULL status
SELECT * FROM orders
WHERE status IS NULL;

-- 4. List distinct addresses
SELECT DISTINCT address FROM orders;

-- 5. Sort by order_date DESC, then total DESC
SELECT * FROM orders
ORDER BY order_date DESC, total DESC;
