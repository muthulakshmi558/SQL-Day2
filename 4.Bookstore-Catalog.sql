CREATE DATABASE bookstore_db;

USE bookstore_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2),
    published_year INT,
    stock INT
);

INSERT INTO books (book_id, title, author, genre, price, published_year, stock) VALUES
(1, 'The Silent Patient', 'Alex Michaelides', 'Fiction', 450.00, 2019, 12),
(2, 'Atomic Habits', 'James Clear', 'Self-help', 620.00, 2018, 7),
(3, 'The Alchemist', 'Paulo Coelho', 'Fiction', 380.00, 2010, 5),
(4, 'Educated', 'Tara Westover', 'Memoir', 550.00, 2018, 4),
(5, 'The Psychology of Money', 'Morgan Housel', 'Finance', 499.00, 2020, 8),
(6, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Fiction', 470.00, 2013, 0),
(7, 'Sapiens', 'Yuval Noah Harari', 'History', 720.00, 2015, NULL),
(8, 'The Book Thief', 'Markus Zusak', 'Fiction', 490.00, 2012, 6),
(9, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 399.00, 2005, 10),
(10, 'The Theory of Everything', 'Stephen Hawking', 'Science', 530.00, 2014, 3);

-- 5. Query: Get all fiction books priced under 500
SELECT title, author, price 
FROM books 
WHERE genre = 'Fiction' AND price < 500;

-- 6. Query: DISTINCT genres
SELECT DISTINCT genre 
FROM books;

-- 7. Query: Titles starting with 'The'
SELECT * 
FROM books 
WHERE title LIKE 'The%';

-- 8. Query: Books published between 2010 and 2023
SELECT * 
FROM books 
WHERE published_year BETWEEN 2010 AND 2023;

-- 9. Query: Books with NULL stock
SELECT * 
FROM books 
WHERE stock IS NULL;

-- 10. Query: Sort by published_year DESC, title ASC
SELECT * 
FROM books 
ORDER BY published_year DESC, title ASC;
