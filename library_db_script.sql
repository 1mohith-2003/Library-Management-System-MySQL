/* =========================================================
LIBRARY MANAGEMENT SYSTEM
MySQL Project
========================================================= */

/* =========================================================

CREATE DATABASE
========================================================= */

CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

/* =========================================================
2. DROP EXISTING TABLES
This allows you to run the complete script again.
========================================================= */

DROP TABLE IF EXISTS fines;
DROP TABLE IF EXISTS book_loans;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS authors;

/* =========================================================
3. CREATE AUTHORS TABLE
========================================================= */

CREATE TABLE authors (
author_id INT PRIMARY KEY,
author_name VARCHAR(100),
country VARCHAR(50)
);

/* =========================================================
4. CREATE BOOKS TABLE
========================================================= */

CREATE TABLE books (
book_id INT PRIMARY KEY,
title VARCHAR(100),
category VARCHAR(50),
price DECIMAL(10,2),
author_id INT,

FOREIGN KEY (author_id)
    REFERENCES authors(author_id)

);

/* =========================================================
5. CREATE MEMBERS TABLE
========================================================= */

CREATE TABLE members (
member_id INT PRIMARY KEY,
member_name VARCHAR(100),
email VARCHAR(100),
phone VARCHAR(15)
);

/* =========================================================
6. CREATE BOOK LOANS TABLE
========================================================= */

CREATE TABLE book_loans (
loan_id INT PRIMARY KEY,
member_id INT,
book_id INT,
issue_date DATE,
due_date DATE,
return_date DATE,

FOREIGN KEY (member_id)
    REFERENCES members(member_id),

FOREIGN KEY (book_id)
    REFERENCES books(book_id)

);

/* =========================================================
7. CREATE FINES TABLE
========================================================= */

CREATE TABLE fines (
fine_id INT PRIMARY KEY,
loan_id INT,
fine_amount DECIMAL(10,2),

FOREIGN KEY (loan_id)
    REFERENCES book_loans(loan_id)

);

/* =========================================================
8. INSERT AUTHORS
========================================================= */

INSERT INTO authors
(author_id, author_name, country)
VALUES
(1, 'J.K. Rowling', 'United Kingdom'),
(2, 'George Orwell', 'United Kingdom'),
(3, 'R.K. Narayan', 'India'),
(4, 'Dan Brown', 'United States'),
(5, 'Paulo Coelho', 'Brazil'),
(6, 'Chetan Bhagat', 'India'),
(7, 'Agatha Christie', 'United Kingdom'),
(8, 'Stephen Hawking', 'United Kingdom');

/* =========================================================
9. INSERT BOOKS
========================================================= */

INSERT INTO books
(book_id, title, category, price, author_id)
VALUES
(101, 'Harry Potter and the Philosophers Stone', 'Fantasy', 450.00, 1),
(102, 'Harry Potter and the Chamber of Secrets', 'Fantasy', 500.00, 1),
(103, '1984', 'Dystopian', 350.00, 2),
(104, 'Animal Farm', 'Political Fiction', 300.00, 2),
(105, 'Malgudi Days', 'Fiction', 400.00, 3),
(106, 'The Guide', 'Fiction', 375.00, 3),
(107, 'The Da Vinci Code', 'Mystery', 550.00, 4),
(108, 'Angels and Demons', 'Thriller', 525.00, 4),
(109, 'The Alchemist', 'Fiction', 450.00, 5),
(110, 'Five Point Someone', 'Fiction', 300.00, 6),
(111, 'Murder on the Orient Express', 'Mystery', 425.00, 7),
(112, 'A Brief History of Time', 'Science', 600.00, 8);

/* =========================================================
10. INSERT MEMBERS
========================================================= */

INSERT INTO members
(member_id, member_name, email, phone)
VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', '9876543210'),
(2, 'Priya Reddy', 'priya@gmail.com', '9876543211'),
(3, 'Arjun Kumar', 'arjun@gmail.com', '9876543212'),
(4, 'Sneha Patel', 'sneha@gmail.com', '9876543213'),
(5, 'Vikram Singh', 'vikram@gmail.com', '9876543214'),
(6, 'Anjali Rao', 'anjali@gmail.com', '9876543215'),
(7, 'Kiran Kumar', 'kiran@gmail.com', '9876543216'),
(8, 'Neha Sharma', 'neha@gmail.com', '9876543217'),
(9, 'Rohit Verma', 'rohit@gmail.com', '9876543218'),
(10, 'Pooja Reddy', 'pooja@gmail.com', '9876543219');

/* =========================================================
11. INSERT BOOK LOANS
========================================================= */

INSERT INTO book_loans
(loan_id, member_id, book_id, issue_date, due_date, return_date)
VALUES
(1, 1, 101, '2026-08-01', '2026-08-08', '2026-08-07'),
(2, 2, 103, '2026-08-02', '2026-08-09', '2026-08-09'),
(3, 3, 105, '2026-08-03', '2026-08-10', NULL),
(4, 4, 107, '2026-08-04', '2026-08-11', NULL),
(5, 5, 109, '2026-08-05', '2026-08-12', '2026-08-12'),
(6, 1, 111, '2026-08-06', '2026-08-13', NULL),
(7, 6, 102, '2026-08-07', '2026-08-14', NULL),
(8, 7, 104, '2026-08-08', '2026-08-15', '2026-08-14'),
(9, 8, 108, '2026-08-09', '2026-08-16', NULL),
(10, 9, 112, '2026-08-10', '2026-08-17', NULL),
(11, 10, 110, '2026-08-11', '2026-08-18', NULL),
(12, 2, 106, '2026-08-12', '2026-08-19', NULL);

/* =========================================================
12. INSERT FINES
========================================================= */

INSERT INTO fines
(fine_id, loan_id, fine_amount)
VALUES
(1, 3, 25.00),
(2, 4, 15.00),
(3, 6, 10.00),
(4, 9, 20.00);

/* =========================================================
13. VIEW ALL TABLES
========================================================= */

SHOW TABLES;

/* =========================================================
14. DISPLAY AUTHORS
========================================================= */

SELECT *
FROM authors;

/* =========================================================
15. DISPLAY BOOKS
========================================================= */

SELECT *
FROM books;

/* =========================================================
16. DISPLAY MEMBERS
========================================================= */

SELECT *
FROM members;

/* =========================================================
17. DISPLAY BOOK LOANS
========================================================= */

SELECT *
FROM book_loans;

/* =========================================================
18. DISPLAY FINES
========================================================= */

SELECT *
FROM fines;

/* =========================================================
19. FIND FICTION BOOKS
========================================================= */

SELECT *
FROM books
WHERE category = 'Fiction';

/* =========================================================
20. BOOKS COSTING MORE THAN 400
========================================================= */

SELECT *
FROM books
WHERE price > 400;

/* =========================================================
21. SORT BOOKS BY PRICE
========================================================= */

SELECT *
FROM books
ORDER BY price DESC;

/* =========================================================
22. BOOKS WITH AUTHORS
========================================================= */

SELECT
b.book_id,
b.title,
b.category,
b.price,
a.author_name,
a.country
FROM books b
JOIN authors a
ON b.author_id = a.author_id;

/* =========================================================
23. COMPLETE LOAN DETAILS
========================================================= */

SELECT
bl.loan_id,
m.member_name,
b.title,
bl.issue_date,
bl.due_date,
bl.return_date
FROM book_loans bl
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id;

/* =========================================================
24. CURRENTLY BORROWED BOOKS
========================================================= */

SELECT
bl.loan_id,
m.member_name,
b.title,
bl.issue_date,
bl.due_date
FROM book_loans bl
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id
WHERE bl.return_date IS NULL;

/* =========================================================
25. RETURNED BOOKS
========================================================= */

SELECT
bl.loan_id,
m.member_name,
b.title,
bl.issue_date,
bl.return_date
FROM book_loans bl
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id
WHERE bl.return_date IS NOT NULL;

/* =========================================================
26. OVERDUE BOOKS
========================================================= */

SELECT
bl.loan_id,
m.member_name,
b.title,
bl.due_date,
bl.return_date
FROM book_loans bl
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id
WHERE bl.due_date < CURRENT_DATE()
AND bl.return_date IS NULL;

/* =========================================================
27. TOTAL NUMBER OF BOOKS
========================================================= */

SELECT
COUNT(*) AS total_books
FROM books;

/* =========================================================
28. AVERAGE BOOK PRICE
========================================================= */

SELECT
AVG(price) AS average_book_price
FROM books;

/* =========================================================
29. MOST EXPENSIVE BOOK
========================================================= */

SELECT *
FROM books
WHERE price = (
SELECT MAX(price)
FROM books
);

/* =========================================================
30. CHEAPEST BOOK
========================================================= */

SELECT *
FROM books
WHERE price = (
SELECT MIN(price)
FROM books
);

/* =========================================================
31. CATEGORY-WISE BOOK COUNT
========================================================= */

SELECT
category,
COUNT(*) AS total_books
FROM books
GROUP BY category;

/* =========================================================
32. CATEGORY-WISE AVERAGE PRICE
========================================================= */

SELECT
category,
COUNT(*) AS total_books,
AVG(price) AS average_price
FROM books
GROUP BY category;

/* =========================================================
33. CATEGORIES HAVING MORE THAN ONE BOOK
========================================================= */

SELECT
category,
COUNT() AS total_books
FROM books
GROUP BY category
HAVING COUNT() > 1;

/* =========================================================
34. MOST BORROWED BOOKS
========================================================= */

SELECT
b.title,
COUNT(bl.loan_id) AS times_borrowed
FROM books b
JOIN book_loans bl
ON b.book_id = bl.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC;

/* =========================================================
35. MOST ACTIVE MEMBERS
========================================================= */

SELECT
m.member_name,
COUNT(bl.loan_id) AS total_loans
FROM members m
JOIN book_loans bl
ON m.member_id = bl.member_id
GROUP BY m.member_id, m.member_name
ORDER BY total_loans DESC;

/* =========================================================
36. TOTAL FINE
========================================================= */

SELECT
SUM(fine_amount) AS total_fine
FROM fines;

/* =========================================================
37. MEMBER-WISE FINE DETAILS
========================================================= */

SELECT
m.member_name,
b.title,
f.fine_amount
FROM fines f
JOIN book_loans bl
ON f.loan_id = bl.loan_id
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id;

/* =========================================================
38. COMPLETE LIBRARY LOAN REPORT
========================================================= */

SELECT
m.member_name AS Member,
b.title AS Book,
a.author_name AS Author,
bl.issue_date AS Issue_Date,
bl.due_date AS Due_Date,
bl.return_date AS Return_Date
FROM book_loans bl
JOIN members m
ON bl.member_id = m.member_id
JOIN books b
ON bl.book_id = b.book_id
JOIN authors a
ON b.author_id = a.author_id
ORDER BY bl.issue_date DESC;

/* =========================================================
END OF LIBRARY MANAGEMENT SYSTEM PROJECT
========================================================= */
