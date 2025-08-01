-- 1. Create the database
CREATE DATABASE digital_wallet_db;
USE digital_wallet_db;

-- 2. Create the transactions table
CREATE TABLE transactions (
    txn_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    txn_type VARCHAR(50),
    txn_date DATE,
    status VARCHAR(20)
);

-- 3. Insert sample data
INSERT INTO transactions (user_id, amount, txn_type, txn_date, status) VALUES
(101, 250.00, 'mobile recharge', CURDATE() - INTERVAL 2 DAY, 'Success'),
(102, 1500.00, 'bill payment', CURDATE() - INTERVAL 5 DAY, 'Success'),
(103, 999.00, 'wallet recharge', CURDATE() - INTERVAL 3 DAY, 'Pending'),
(104, 100.00, 'DTH recharge', CURDATE() - INTERVAL 7 DAY, 'Success'),
(105, 50.00, 'money transfer', CURDATE() - INTERVAL 10 DAY, NULL),
(106, 200.00, 'wallet top-up', CURDATE() - INTERVAL 1 DAY, 'Failed'),
(107, 500.00, 'prepaid recharge', CURDATE() - INTERVAL 4 DAY, 'Success'),
(108, 750.00, 'recharge cashback', CURDATE() - INTERVAL 6 DAY, NULL);

-- 4. Filter transactions between ₹100 and ₹1000
SELECT user_id, amount, txn_type
FROM transactions
WHERE amount BETWEEN 100 AND 1000;

-- 5. Find txn_type containing “recharge”
SELECT *
FROM transactions
WHERE txn_type LIKE '%recharge%';

-- 6. Identify transactions with NULL status
SELECT *
FROM transactions
WHERE status IS NULL;

-- 7. Sort all transactions by txn_date DESC
SELECT *
FROM transactions
ORDER BY txn_date DESC;
