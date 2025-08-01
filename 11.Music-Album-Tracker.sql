-- 1. Create the database
CREATE DATABASE music_album_db;
USE music_album_db;

-- 2. Create the albums table
CREATE TABLE albums (
    album_id INT AUTO_INCREMENT PRIMARY KEY,
    artist VARCHAR(100),
    genre VARCHAR(50),
    title VARCHAR(100),
    release_year INT,
    price DECIMAL(6,2)
);

-- 3. Insert sample data (optional for testing)
INSERT INTO albums (artist, genre, title, release_year, price) VALUES
('John Coltrane', 'Jazz', 'A Love Supreme', 2016, 499.99),
('Ludovico Einaudi', 'Classical', 'Elements', 2017, 299.00),
('Miles Davis', 'Jazz', 'Kind of Blue', 1959, 399.99),
('Yiruma', 'Classical', 'First Love', 2020, NULL),
('Norah Jones', 'Jazz', 'Come Away with Me', 2018, 349.00),
('The Beatles', 'Rock', 'Love Songs', 2019, 599.00),
('Adele', 'Pop', '25', 2015, 499.00),
('Andrea Bocelli', 'Classical', 'Amore', 2014, 279.50),
('Ella Fitzgerald', 'Jazz', 'Someone to Watch Over Me', 2021, 320.00);

-- 4. Albums in genre 'Jazz' or 'Classical' released after 2015
SELECT title, artist, price
FROM albums
WHERE (genre = 'Jazz' OR genre = 'Classical') AND release_year > 2015;

-- 5. List all distinct artists
SELECT DISTINCT artist
FROM albums;

-- 6. Album titles containing "Love"
SELECT *
FROM albums
WHERE title LIKE '%Love%';

-- 7. Albums with NULL price
SELECT *
FROM albums
WHERE price IS NULL;

-- 8. Sort albums by release_year DESC, then title ASC
SELECT *
FROM albums
ORDER BY release_year DESC, title ASC;
