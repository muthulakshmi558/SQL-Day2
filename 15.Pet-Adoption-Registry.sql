-- Create the pet_adoption_db database
CREATE DATABASE pet_adoption_db;
USE pet_adoption_db;

-- Create the pets table
CREATE TABLE pets (
    pet_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    species VARCHAR(30),
    breed VARCHAR(50),
    age INT,
    adopted BOOLEAN,
    owner_name VARCHAR(100)
);

-- Insert sample data
INSERT INTO pets (name, species, breed, age, adopted, owner_name) VALUES
('Buddy', 'Dog', 'German Shepherd', 3, FALSE, NULL),
('Luna', 'Cat', 'Persian', 2, TRUE, 'Priya Kumar'),
('Rocky', 'Dog', 'Labrador', 4, TRUE, 'Arun Das'),
('Milo', 'Dog', 'Australian Shepherd', 1, FALSE, NULL),
('Snowy', 'Rabbit', 'Dutch', 2, FALSE, NULL),
('Simba', 'Cat', 'Siamese', 5, TRUE, 'Meena R'),
('Bruno', 'Dog', 'Golden Retriever', 6, TRUE, 'Kiran Rao'),
('Shadow', 'Dog', 'Belgian Shepherd', 3, FALSE, NULL),
('Coco', 'Parrot', 'African Grey', 2, FALSE, NULL),
('Oreo', 'Cat', 'Maine Coon', 1, FALSE, NULL);

-- 1. Retrieve pets not yet adopted
SELECT * FROM pets
WHERE adopted = FALSE;

-- 2. Pets aged between 1 and 5
SELECT * FROM pets
WHERE age BETWEEN 1 AND 5;

-- 3. Find pets with breed containing 'shepherd'
SELECT * FROM pets
WHERE breed LIKE '%shepherd%';

-- 4. Show name, breed, species for those matching shepherd in breed
SELECT name, breed, species
FROM pets
WHERE breed LIKE '%shepherd%';

-- 5. Identify pets with NULL owner
SELECT * FROM pets
WHERE owner_name IS NULL;

-- 6. List all distinct species
SELECT DISTINCT species FROM pets;

-- 7. Sort pets by age ASC, then name ASC
SELECT * FROM pets
ORDER BY age ASC, name ASC;
