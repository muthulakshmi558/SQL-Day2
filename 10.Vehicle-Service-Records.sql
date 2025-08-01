-- 1. Create the database
CREATE DATABASE vehicle_service_db;

-- 2. Use the database
USE vehicle_service_db;

-- 3. Create the services table
CREATE TABLE services (
    service_id INT PRIMARY KEY,
    vehicle_no VARCHAR(20),
    service_type VARCHAR(100),
    cost DECIMAL(10,2),
    service_date DATE,
    technician VARCHAR(100)
);

-- 4. Insert sample data
INSERT INTO services (service_id, vehicle_no, service_type, cost, service_date, technician) VALUES
(1, 'TN10AB1234', 'Oil Change', 1200.00, CURDATE() - INTERVAL 10 DAY, 'Ravi'),
(2, 'TN11XY6789', 'Brake Check', 800.00, CURDATE() - INTERVAL 5 DAY, 'Mani'),
(3, 'TN09ZZ0009', 'Engine Tuning', 2200.00, CURDATE() - INTERVAL 40 DAY, 'Kumar'),
(4, 'TN07PQ3499', 'Battery Replacement', 1500.00, CURDATE() - INTERVAL 20 DAY, NULL),
(5, 'KA01MN4455', 'Tire Rotation', 600.00, CURDATE() - INTERVAL 15 DAY, 'Siva'),
(6, 'AP03JK9999', 'AC Repair', 1800.00, CURDATE() - INTERVAL 3 DAY, 'Selva'),
(7, 'TN10AB4567', 'Oil Change', 500.00, CURDATE() - INTERVAL 60 DAY, NULL),
(8, 'TN11XY9999', 'Brake Check', 2000.00, CURDATE() - INTERVAL 2 DAY, 'Ravi'),
(9, 'KL08UV4321', 'Painting', 3000.00, CURDATE() - INTERVAL 25 DAY, 'Kiran'),
(10, 'MH12GH9099', 'Wheel Alignment', 1300.00, CURDATE() - INTERVAL 8 DAY, NULL);

-- 5. Query: Vehicles serviced in the last 30 days
SELECT vehicle_no, service_type, cost 
FROM services 
WHERE service_date >= CURDATE() - INTERVAL 30 DAY;

-- 6. Query: Vehicles ending with "9"
SELECT * 
FROM services 
WHERE vehicle_no LIKE '%9';

-- 7. Query: Services with cost between 500 and 2000
SELECT * 
FROM services 
WHERE cost BETWEEN 500 AND 2000;

-- 8. Query: Records with NULL technician
SELECT * 
FROM services 
WHERE technician IS NULL;

-- 9. Query: DISTINCT service types
SELECT DISTINCT service_type 
FROM services;

-- 10. Query: Sort by service_date DESC, cost ASC
SELECT * 
FROM services 
ORDER BY service_date DESC, cost ASC;
