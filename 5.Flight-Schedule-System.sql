CREATE DATABASE flight_db;

USE flight_db;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20),
    origin VARCHAR(100),
    destination VARCHAR(100),
    status VARCHAR(50),
    departure_time TIME
);

INSERT INTO flights (flight_id, flight_number, origin, destination, status, departure_time) VALUES
(1, '6E101', 'Delhi', 'Chennai', 'On Time', '06:45:00'),
(2, 'AI202', 'Mumbai', 'Kolkata', 'Delayed', '09:30:00'),
(3, '6E303', 'Bangalore', 'Mumbai', 'On Time', '11:15:00'),
(4, 'AI404', 'Hyderabad', 'Chennai', NULL, '14:00:00'),
(5, 'SJ505AI', 'Pune', 'Ahmedabad', 'Cancelled', '16:30:00'),
(6, 'AI606AI', 'Delhi', 'Bangalore', 'On Time', '17:45:00'),
(7, 'QA707', 'Kolkata', 'Goa', NULL, '19:00:00'),
(8, '6E808', 'Mumbai', 'Delhi', 'On Time', '21:20:00'),
(9, 'SJ909', 'Goa', 'Chennai', 'Delayed', '23:50:00'),
(10, 'TR010AI', 'Chennai', 'Trichy', 'On Time', '05:10:00');

-- 5. Query: Flights going to Chennai or Mumbai
SELECT flig fht_number, origin, destination 
FROM flights 
WHERE destination IN ('Chennai', 'Mumbai');

-- 6. Query: Flights ending with 'AI'
SELECT * 
FROM flights 
WHERE flight_number LIKE '%AI';

-- 7. Query: Departure times between 06:00 and 18:00
SELECT * 
FROM flights 
WHERE departure_time BETWEEN '06:00:00' AND '18:00:00';

-- 8. Query: Flights with NULL status
SELECT * 
FROM flights 
WHERE status IS NULL;

-- 9. Query: Unique destinations
SELECT DISTINCT destination 
FROM flights;

-- 10. Query: Sort by departure_time ascending
SELECT * 
FROM flights 
ORDER BY departure_time ASC;
