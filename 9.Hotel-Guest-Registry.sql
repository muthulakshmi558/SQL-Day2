-- 1. Create the database
CREATE DATABASE hotel_registry_db;

-- 2. Use the database
USE hotel_registry_db;

-- 3. Create the guests table
CREATE TABLE guests (
    guest_id INT PRIMARY KEY,
    name VARCHAR(100),
    room_type VARCHAR(50),
    check_in DATE,
    check_out DATE,
    payment_status VARCHAR(20)
);

-- 4. Insert sample data
INSERT INTO guests (guest_id, name, room_type, check_in, check_out, payment_status) VALUES
(1, 'Karthik Raj', 'Deluxe', '2025-07-01', '2025-07-05', 'Paid'),
(2, 'Ananya Rao', 'Suite', '2025-07-03', '2025-07-10', NULL),
(3, 'Kiran Kumar', 'Standard', '2025-07-08', '2025-07-15', NULL),
(4, 'Priya Mehta', 'Deluxe', '2025-06-30', '2025-07-02', 'Paid'),
(5, 'Keerthana', 'Suite', '2025-07-04', '2025-07-08', NULL),
(6, 'Ravi Shankar', 'Standard', '2025-07-09', '2025-07-11', 'Unpaid');

-- 5. Retrieve guests who stayed between two specific dates (check_in)
SELECT name, room_type, check_in
FROM guests
WHERE check_in BETWEEN '2025-07-01' AND '2025-07-10';

-- 6. Guests with NULL payment_status
SELECT name, room_type, check_in
FROM guests
WHERE payment_status IS NULL;

-- 7. Guests whose names start with "K"
SELECT name, room_type, check_in
FROM guests
WHERE name LIKE 'K%';

-- 8. List distinct room types
SELECT DISTINCT room_type
FROM guests;

-- 9. Sort by check_out DESC, name ASC
SELECT *
FROM guests
ORDER BY check_out DESC, name ASC;
