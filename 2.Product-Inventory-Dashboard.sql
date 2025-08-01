CREATE DATABASE product_inventory_db;

USE product_inventory_db;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    supplier VARCHAR(100),
    description TEXT
);

INSERT INTO products (product_id, name, category, price, stock, supplier, description) VALUES
(1, 'Smartphone X', 'Electronics', 899.99, 25, 'TechCorp', 'Latest model'),
(2, 'Laptop Pro', 'Electronics', 1200.00, 10, 'CompWorld', 'High performance laptop'),
(3, 'Wireless Earbuds', 'Accessories', 149.99, 50, 'SoundMax', 'Noise cancelling'),
(4, 'Desk Phone', 'Electronics', 299.99, 0, 'OfficeEquip', NULL),
(5, 'Gaming Monitor', 'Electronics', 699.00, 8, 'DisplayHub', '4K UHD display'),
(6, 'Office Chair', 'Furniture', 349.99, 15, 'FurniCo', 'Ergonomic design'),
(7, 'Smartphone Mini', 'Electronics', 499.99, 30, 'TechCorp', 'Compact version'),
(8, 'Table Lamp', 'Furniture', 99.99, 0, 'LightWorld', 'LED with dimmer'),
(9, 'Smartphone Ultra', 'Electronics', 5200.00, 5, 'TechCorp', 'Premium flagship model'),
(10, 'Bluetooth Speaker', 'Accessories', 249.50, 20, 'SoundMax', NULL);

SELECT name, category, price
FROM products
WHERE price BETWEEN 100 AND 1000;

SELECT * 
FROM products 
WHERE name LIKE '%phone%';

SELECT * 
FROM products 
WHERE description IS NULL;

SELECT DISTINCT supplier 
FROM products;

SELECT * 
FROM products 
WHERE stock = 0 OR price > 5000;

SELECT * 
FROM products 
ORDER BY category, price DESC;
