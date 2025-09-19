-- Library Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Author Table
CREATE TABLE Author (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    birthdate DATE
);

-- Book Table
CREATE TABLE Book (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    genre VARCHAR(50),
    published_year YEAR,
    author_id INT,
    FOREIGN KEY (author_id) REFERENCES Author(author_id)
);

-- Member Table
CREATE TABLE Member (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    join_date Date
);

-- Staff Table
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role VARCHAR(50),
    hire_date DATE
);

-- Insert Values

-- Insert into Table Author

INSERT INTO Author (name, birthdate) VALUES
('George Orwell', '1903-06-25'),
('Jane Austen', '1775-12-16'),
('J.K. Rowling', '1965-07-31'),
('Chinua Achebe', '1930-11-16');

-- Insert into Table Book

INSERT INTO Book (title, genre, published_year, author_id) VALUES
('1984', 'Dystopian', 1949, 1),
('Pride and Prejudice', 'Romance', 1813, 2),
('Harry Potter and the Sorcerer\'s Stone', 'Fantasy', 1997, 3),
('Things Fall Apart', 'Historical Fiction', 1958, 4);

-- Insert into Table Member 

INSERT INTO Member (name, email, join_date) VALUES
('Alice Smith', 'alice@example.com', '2025-01-10'),
('Bob Jones', 'bob@example.com', '2025-02-15'),
('Cynthia Wang', 'cynthia@example.com', '2025-03-20'),
('David Kim', 'david@example.com', '2025-04-05');

-- Insert into Table Staff

INSERT INTO Staff (name, role, hire_date) VALUES
('Clara Admin', 'Librarian', '2023-01-15'),
('Ethan Moore', 'Assistant Librarian', '2024-06-01'),
('Fatima Noor', 'Archivist', '2022-11-20'),
('Gregory Lee', 'IT Support', '2025-05-10');