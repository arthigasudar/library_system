-- 03_queries.sql
USE library_system;

-- 1. Retrieve all books currently on loan (Demonstrates INNER JOIN & WHERE)
SELECT b.title, b.author, m.first_name, m.last_name, br.borrow_date, br.due_date
FROM borrow_records br
INNER JOIN books b ON br.book_id = b.book_id
INNER JOIN members m ON br.member_id = m.member_id
WHERE br.return_date IS NULL;

-- 2. List all books borrowed by a specific member (e.g., Alice Smith, member_id = 1) (Demonstrates ORDER BY)
SELECT b.title, br.borrow_date, br.due_date, br.return_date
FROM borrow_records br
INNER JOIN books b ON br.book_id = b.book_id
WHERE br.member_id = 1
ORDER BY br.borrow_date DESC;

-- 3. Find the most borrowed book (Demonstrates GROUP BY, COUNT, ORDER BY, LIMIT)
SELECT b.title, COUNT(br.borrow_id) AS times_borrowed
FROM borrow_records br
INNER JOIN books b ON b.book_id = br.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC
LIMIT 1;

-- 4. Calculate the total number of active borrows per member (Demonstrates LEFT JOIN & GROUP BY)
SELECT m.first_name, m.last_name, COUNT(br.borrow_id) AS active_borrows
FROM members m
LEFT JOIN borrow_records br ON m.member_id = br.member_id AND br.return_date IS NULL
GROUP BY m.member_id, m.first_name, m.last_name
ORDER BY active_borrows DESC;

-- 5. Retrieve all overdue loans based on a due date comparison
SELECT b.title, m.first_name, m.last_name, br.due_date, DATEDIFF(CURRENT_DATE(), br.due_date) AS days_overdue
FROM borrow_records br
INNER JOIN books b ON br.book_id = b.book_id
INNER JOIN members m ON br.member_id = m.member_id
WHERE br.return_date IS NULL AND br.due_date < CURRENT_DATE();

-- 6. Demonstrate other aggregate functions (SUM, AVG)
SELECT 
    COUNT(book_id) AS variety_of_books,
    SUM(total_copies) AS total_physical_books,
    SUM(price * total_copies) AS total_inventory_value,
    AVG(price) AS average_book_price
FROM books;
