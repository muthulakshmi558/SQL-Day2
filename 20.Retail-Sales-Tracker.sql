-- 1. Create the database
CREATE DATABASE retail_db;

-- 2. Use the database
USE retail_db;

-- 3. Create the sales table
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT,
    sale_date DATE
);

-- 4. Insert sample data
INSERT INTO sales (sale_id, item_name, category, price, quantity, sale_date) VALUES
(1, 'iPhone 14 Pro', 'Electronics', 120000.00, 1, CURDATE() - INTERVAL 2 DAY),
(2, 'MacBook Pro', 'Electronics', 175000.00, 2, CURDATE() - INTERVAL 3 DAY),
(3, 'Dell Inspiron', 'Electronics', 58000.00, 3, CURDATE() - INTERVAL 5 DAY),
(4, 'Sony Headphones', 'Accessories', 4500.00, 2, CURDATE() - INTERVAL 10 DAY),
(5, 'Pro Blender', 'Kitchen', 5200.00, 2, CURDATE() - INTERVAL 7 DAY),
(6, 'Running Shoes', 'Footwear', 3200.00, NULL, CURDATE() - INTERVAL 1 DAY),
(7, 'Smart TV', 'Electronics', 65000.00, 2, CURDATE() - INTERVAL 4 DAY),
(8, 'Gaming Pro Chair', 'Furniture', 8900.00, 1, CURDATE() - INTERVAL 8 DAY),
(9, 'Office Desk', 'Furniture', 10400.00, 2, CURDATE() - INTERVAL 6 DAY),
(10, 'Pro Juicer', 'Kitchen', 5600.00, 2, CURDATE());

-- 5. Query: Items with price > 500 and quantity >= 2
SELECT * 
FROM sales 
WHERE price > 500 AND quantity >= 2;

-- 6. Query: Items containing "Pro"
SELECT * 
FROM sales 
WHERE item_name LIKE '%Pro%';

-- 7. Query: Sales with NULL quantity
SELECT * 
FROM sales 
WHERE quantity IS NULL;

-- 8. Query: DISTINCT categories
SELECT DISTINCT category 
FROM sales;

-- 9. Query: Sort by sale_date DESC, price DESC
SELECT * 
FROM sales 
ORDER BY sale_date DESC, price DESC;
