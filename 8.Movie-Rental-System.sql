CREATE DATABASE movie_rental;
USE movie_rental;

CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(5,2),
    rating DECIMAL(3,1),
    available BOOLEAN
);

INSERT INTO movies (title, genre, price, rating, available) VALUES
('Star Wars: A New Hope', 'Action', 150.00, 8.6, TRUE),
('The Dark Knight', 'Action', 120.00, 9.0, TRUE),
('Inception', 'Thriller', 140.00, 8.8, FALSE),
('Star Trek Beyond', 'Sci-Fi', 130.00, 7.1, TRUE),
('Starship Troopers', 'Action', 100.00, NULL, TRUE),
('Gone Girl', 'Thriller', 110.00, 8.1, TRUE),
('Starstruck', 'Romance', 90.00, 6.5, TRUE),
('The Conjuring', 'Horror', 115.00, 7.5, TRUE),
('Mission Impossible', 'Action', 160.00, 8.2, FALSE),
('Se7en', 'Thriller', 125.00, 8.6, TRUE);

-- 1. List all available Action or Thriller movies (title, genre, rating)
SELECT title, genre, rating
FROM movies
WHERE available = TRUE AND genre IN ('Action', 'Thriller');

-- 2. Find movies with "Star" in the title
SELECT *
FROM movies
WHERE title LIKE '%Star%';

-- 3. Identify movies with NULL ratings
SELECT *
FROM movies
WHERE rating IS NULL;

-- 4. List all distinct genres
SELECT DISTINCT genre FROM movies;

-- 5. Sort movies by rating DESC, then price ASC
SELECT *
FROM movies
ORDER BY rating DESC, price ASC;
