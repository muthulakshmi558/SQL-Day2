-- Create the transport_db database
CREATE DATABASE transport_db;
USE transport_db;

-- Create the routes table
CREATE TABLE routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    bus_no VARCHAR(20),
    origin VARCHAR(50),
    destination VARCHAR(50),
    departure TIME,
    arrival TIME,
    status VARCHAR(20)
);

-- Insert sample data
INSERT INTO routes (bus_no, origin, destination, departure, arrival, status) VALUES
('TN01AB1234', 'Coimbatore', 'Madurai', '06:00:00', '10:00:00', 'On Time'),
('TN02XY2345', 'Coimbatore', 'Chennai', '07:30:00', '14:30:00', 'Delayed'),
('TN03CD3456', 'Madurai', 'Coimbatore', '12:00:00', '16:00:00', NULL),
('TN04EF4567', 'Trichy', 'Sivaganga', '08:00:00', '11:30:00', 'On Time'),
('TN05GH5678', 'Coimbatore', 'Salempur', '09:15:00', '13:45:00', NULL),
('TN06IJ6789', 'Erode', 'Madurai', '05:30:00', '09:30:00', 'Cancelled'),
('TN07KL7890', 'Salem', 'Theni', '10:00:00', '14:00:00', 'On Time'),
('TN08MN8901', 'Coimbatore', 'Nagapattinam', '11:00:00', '17:00:00', 'On Time');

-- 1. Select buses from 'Coimbatore' to 'Madurai'
SELECT bus_no, departure, arrival
FROM routes
WHERE origin = 'Coimbatore' AND destination = 'Madurai';

-- 2. Find destinations ending in 'pur'
SELECT *
FROM routes
WHERE destination LIKE '%pur';

-- 3. Use IN for multiple cities (e.g., Coimbatore, Madurai, Trichy)
SELECT *
FROM routes
WHERE origin IN ('Coimbatore', 'Madurai', 'Trichy');

-- 4. Find routes where status IS NULL
SELECT *
FROM routes
WHERE status IS NULL;

-- 5. Sort all routes by departure time ascending
SELECT *
FROM routes
ORDER BY departure ASC;
