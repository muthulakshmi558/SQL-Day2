-- 1. Create the database
CREATE DATABASE clinic_db;

-- 2. Use the database
USE clinic_db;

-- 3. Create the appointments table
CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    doctor_name VARCHAR(100),
    date DATE,
    status VARCHAR(50),
    notes TEXT
);

-- 4. Insert sample data
INSERT INTO appointments (appointment_id, patient_name, doctor_name, date, status, notes) VALUES
(1, 'Ramesh', 'Dr. Kumar', CURDATE() - INTERVAL 2 DAY, 'Completed', 'Follow-up in 2 weeks'),
(2, 'Sathya', 'Dr. Priya', CURDATE() - INTERVAL 1 DAY, 'Cancelled', NULL),
(3, 'Meena', 'Dr. Raj', CURDATE(), 'Scheduled', 'Needs blood test'),
(4, 'Johnathan', 'Dr. Kumar', CURDATE() + INTERVAL 2 DAY, 'Scheduled', NULL),
(5, 'Tharun', 'Dr. Priya', CURDATE() + INTERVAL 3 DAY, 'Scheduled', 'First visit'),
(6, 'Nithya', 'Dr. Arjun', CURDATE() - INTERVAL 10 DAY, 'Completed', 'Prescribed medication'),
(7, 'Sethu', 'Dr. Arjun', CURDATE() + INTERVAL 5 DAY, 'Scheduled', NULL),
(8, 'Bhavani', 'Dr. Raj', CURDATE() - INTERVAL 4 DAY, 'Completed', 'Routine checkup'),
(9, 'Gautham', 'Dr. Kumar', CURDATE() + INTERVAL 1 DAY, 'Scheduled', 'Blood pressure high'),
(10, 'Karthik', 'Dr. Priya', CURDATE() - INTERVAL 3 DAY, 'Completed', NULL);

-- 5. Query: Appointments within current week (Sun to Sat)
SELECT * 
FROM appointments 
WHERE WEEK(date) = WEEK(CURDATE()) AND YEAR(date) = YEAR(CURDATE());

-- 6. Query: Patients with 'th' in their name
SELECT * 
FROM appointments 
WHERE patient_name LIKE '%th%';

-- 7. Query: Show doctor_name, date, status
SELECT doctor_name, date, status 
FROM appointments;

-- 8. Query: Appointments with NULL notes
SELECT * 
FROM appointments 
WHERE notes IS NULL;

-- 9. Query: DISTINCT doctors
SELECT DISTINCT doctor_name 
FROM appointments;

-- 10. Query: Sort by date DESC
SELECT * 
FROM appointments 
ORDER BY date DESC;
