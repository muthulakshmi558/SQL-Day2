-- 1. Create the database
CREATE DATABASE loan_tracker_db;
USE loan_tracker_db;

-- 2. Create the loans table
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    applicant_name VARCHAR(100),
    amount DECIMAL(10,2),
    loan_type VARCHAR(50),
    status VARCHAR(20),
    approval_date DATE
);

-- 3. Insert sample data
INSERT INTO loans (applicant_name, amount, loan_type, status, approval_date) VALUES
('Arjun', 150000.00, 'Home', 'Approved', '2024-11-15'),
('Sneha', 20000.00, 'Personal', 'Rejected', NULL),
('Rahul', 50000.00, 'Education', 'Pending', NULL),
('Divya', 125000.00, 'Home', 'Approved', '2024-12-10'),
('Vikram', 275000.00, 'Car', 'Approved', '2025-01-05'),
('Meera', 75000.00, 'Education', 'Approved', '2024-10-20'),
('Suresh', 300000.00, 'Business', 'Pending', NULL),
('Anjali', 180000.00, 'Home', 'Pending', NULL);

-- 4. Filter loans with amount BETWEEN 50,000 and 2,00,000 and loan_type IN ('Home', 'Education')
SELECT applicant_name, amount, status
FROM loans
WHERE amount BETWEEN 50000 AND 200000
  AND loan_type IN ('Home', 'Education');

-- 5. Check loans with NULL approval_date
SELECT *
FROM loans
WHERE approval_date IS NULL;

-- 6. Sort loans by amount in descending order
SELECT *
FROM loans
ORDER BY amount DESC;
