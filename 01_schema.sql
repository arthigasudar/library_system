-- 01_schema.sql
-- Create the library database
CREATE DATABASE IF NOT EXISTS library_system;
USE library_system;

-- Drop existing tables to allow safe re-runs
DROP TABLE IF EXISTS borrow_records;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS members;

-- Create 'members' table
-- Demonstrates INT, VARCHAR, DATE, BOOLEAN data types
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    join_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

-- Create 'books' table
-- Demonstrates DECIMAL data type in addition to others
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    publication_year INT,
    price DECIMAL(6,2) NOT NULL,
    total_copies INT NOT NULL DEFAULT 1,
    available_copies INT NOT NULL DEFAULT 1
);

-- Create 'borrow_records' table (handles one-to-many from members and books)
CREATE TABLE borrow_records (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    -- Demonstrating foreign keys (one-to-many)
    FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
);

-- Indexes to improve query performance (e.g., when filtering by member or looking up specific books).
-- Performance Impact: Speeds up JOIN operations and WHERE clause filtering, 
-- though it slightly slows down INSERT/UPDATE/DELETE operations due to index maintenance overhead.
CREATE INDEX idx_member_id ON borrow_records(member_id);
CREATE INDEX idx_book_id ON borrow_records(book_id);
CREATE INDEX idx_due_date ON borrow_records(due_date);
