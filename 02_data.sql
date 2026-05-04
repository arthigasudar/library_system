-- 02_data.sql
USE library_system;

-- 1. INSERT operations (Core CRUD)
-- Insert 5 members
-- Demonstrates inserting various data types: string, date, boolean
INSERT INTO members (first_name, last_name, email, join_date, is_active) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '2023-01-15', TRUE),
('Bob', 'Johnson', 'bob.johnson@example.com', '2023-03-22', TRUE),
('Charlie', 'Brown', 'charlie.brown@example.com', '2023-05-10', FALSE),
('Diana', 'Prince', 'diana.prince@example.com', '2023-08-01', TRUE),
('Eve', 'Davis', 'eve.davis@example.com', '2024-01-05', TRUE);

-- Insert 5 books
INSERT INTO books (title, author, isbn, publication_year, price, total_copies, available_copies) VALUES
('The Great Gatsby', 'F. Scott Fitzgerald', '978-0743273565', 1925, 15.99, 3, 2),
('1984', 'George Orwell', '978-0451524935', 1949, 12.50, 4, 3),
('To Kill a Mockingbird', 'Harper Lee', '978-0060935467', 1960, 18.00, 2, 0),
('Pride and Prejudice', 'Jane Austen', '978-0141439518', 1813, 9.99, 5, 5),
('Moby-Dick', 'Herman Melville', '978-0142437247', 1851, 22.50, 2, 1);

-- Insert 6 borrow records
-- Over 10 total records so far inserted across all tables combining members, books & borrow_records
INSERT INTO borrow_records (member_id, book_id, borrow_date, due_date, return_date) VALUES
(1, 1, '2023-11-01', '2023-11-15', NULL),          -- Alice borrowed Gatsby (Active)
(2, 2, '2023-09-01', '2023-09-15', NULL),          -- Bob borrowed 1984 (Overdue as past date)
(1, 4, '2023-05-01', '2023-05-15', '2023-05-10'),  -- Alice borrowed and returned Pride & Prejudice
(4, 3, '2023-11-05', '2023-11-19', NULL),          -- Diana borrowed Mockingbird
(4, 5, '2023-11-06', '2023-11-20', NULL),          -- Diana borrowed Moby-Dick
(3, 3, '2023-08-01', '2023-08-15', NULL);          -- Charlie borrowed Mockingbird (Overdue as past date)

-- 2. UPDATE operation (Core CRUD)
-- Update a member's email address
UPDATE members 
SET email = 'alice.newemail@example.com' 
WHERE member_id = 1;

-- Update the available copies of a book to represent checkout logically
UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 3;

-- 3. DELETE operation (Core CRUD)
-- Delete a member who is inactive, assuming they have no loans restricting deletion
-- (Eve Davis hasn't borrowed any books, so CASCADE or standard won't trigger on borrowings restrictions)
DELETE FROM members 
WHERE first_name = 'Eve' AND last_name = 'Davis';
