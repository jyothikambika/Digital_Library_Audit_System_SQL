
-- DATABASE CREATION
CREATE database DigitalLibraryAudit5;
USE DigitalLibraryAudit5;

-- TABLE CREATION
CREATE TABLE Books (
    Book_id INT PRIMARY KEY,
    Book_Title VARCHAR(100),
    Author_Name VARCHAR(100),
    Category VARCHAR(50)
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    Student_name VARCHAR(100),
    Email VARCHAR(100),
    last_activity DATE
);

-- TABLE CREATION & DEFINING KEYS
CREATE TABLE IssuedBooks (
    issue_id INT PRIMARY KEY,
    book_id INT,
    student_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Books VALUES	
(1, 'Java Basics', 'James Gosling', 'Programming'),
(2, 'Python Guide', 'Guido Rossum', 'Programming'),
(3, 'World History', 'Smith', 'History');

-- INSERTION OF VALUES
INSERT INTO Books VALUES
(4, 'Data Science Intro', 'Andrew Ng', 'AI'),
(5, 'Machine Learning', 'Tom Mitchell', 'AI'),
(6, 'Deep Learning', 'Ian Goodfellow', 'AI'),
(7, 'C Programming', 'Dennis Ritchie', 'Programming'),
(8, 'C++ Mastery', 'Bjarne Stroustrup', 'Programming'),
(9, 'Operating Systems', 'Silberschatz', 'CS'),
(10, 'Computer Networks', 'Tanenbaum', 'CS'),
(11, 'DBMS Concepts', 'Korth', 'CS'),
(12, 'Cyber Security', 'William Stallings', 'Security'),
(13, 'Ethical Hacking', 'Kevin Mitnick', 'Security'),
(14, 'Ancient Civilizations', 'Clark', 'History'),
(15, 'Modern India', 'Bipan Chandra', 'History'),
(16, 'Physics Fundamentals', 'Halliday', 'Science'),
(17, 'Chemistry Basics', 'Brown', 'Science'),
(18, 'Biology Today', 'Campbell', 'Science'),
(19, 'Mathematics 101', 'Stewart', 'Math'),
(20, 'Linear Algebra', 'Gilbert Strang', 'Math'),
(21, 'Statistics Intro', 'Freedman', 'Math'),
(22, 'Artificial Intelligence', 'Russell', 'AI'),
(23, 'Cloud Computing', 'Thomas Erl', 'CS'),
(24, 'Big Data Analytics', 'Viktor Mayer', 'CS'),
(25, 'Data Structures', 'Mark Allen', 'Programming');

INSERT INTO Students VALUES
(101, 'Akash', 'akash@gmail.com', '2024-01-01'),
(102, 'Rahul', 'rahul@gmail.com', '2021-05-10'),
(103, 'Priya', 'priya@gmail.com', '2025-02-01');

INSERT INTO Students VALUES
(105, 'Ravi', 'ravi@gmail.com', '2023-07-20'),
(106, 'Sneha', 'sneha@gmail.com', '2022-06-18'),
(107, 'Anjali', 'anjali@gmail.com', '2024-09-10'),
(108, 'Vikram', 'vikram@gmail.com', '2021-11-22'),
(109, 'Arjun', 'arjun@gmail.com', '2025-01-15'),
(110, 'Meena', 'meena@gmail.com', '2022-02-10'),
(111, 'Suresh', 'suresh@gmail.com', '2023-03-05'),
(112, 'Divya', 'divya@gmail.com', '2020-08-30'),
(113, 'Manoj', 'manoj@gmail.com', '2024-04-12'),
(114, 'Pooja', 'pooja@gmail.com', '2021-12-01'),
(115, 'Ramesh', 'ramesh@gmail.com', '2023-09-19'),
(116, 'Neha', 'neha@gmail.com', '2025-03-01'),
(117, 'Karthik', 'karthik@gmail.com', '2022-05-14'),
(118, 'Swathi', 'swathi@gmail.com', '2023-11-11'),
(119, 'Varun', 'varun@gmail.com', '2024-07-07'),
(120, 'Deepika', 'deepika@gmail.com', '2021-01-01'),
(121, 'Harsha', 'harsha@gmail.com', '2022-09-09'),
(122, 'Teja', 'teja@gmail.com', '2023-12-12'),
(123, 'Nikhil', 'nikhil@gmail.com', '2024-06-06'),
(124, 'Akhil', 'akhil@gmail.com', '2020-10-10'),
(125, 'Sai', 'sai@gmail.com', '2025-01-01');

INSERT INTO IssuedBooks VALUES
(1, 1, 101, '2025-03-01', NULL),
(2, 2, 102, '2025-02-10', '2025-02-15'),
(3, 3, 103, '2025-03-20', NULL);

INSERT INTO IssuedBooks VALUES
(5, 5, 105, '2025-01-10', '2025-01-20'),
(6, 6, 106, '2025-02-01', NULL),
(7, 7, 107, '2025-03-15', NULL),
(8, 8, 108, '2025-01-25', '2025-02-05'),
(9, 9, 109, '2025-02-28', NULL),
(10, 10, 110, '2025-03-05', NULL),
(11, 11, 111, '2025-02-12', '2025-02-18'),
(12, 12, 112, '2024-11-10', NULL),
(13, 13, 113, '2025-03-01', NULL),
(14, 14, 114, '2025-01-01', '2025-01-10'),
(15, 15, 115, '2025-02-20', NULL),
(16, 16, 116, '2025-03-10', NULL),
(17, 17, 117, '2025-02-05', '2025-02-15'),
(18, 18, 118, '2025-01-15', NULL),
(19, 19, 119, '2025-03-18', NULL),
(20, 20, 120, '2025-02-22', '2025-03-01'),
(21, 21, 121, '2025-03-02', NULL),
(22, 22, 122, '2025-01-30', NULL),
(23, 23, 123, '2025-02-25', NULL),
(24, 24, 124, '2024-12-15', NULL),
(25, 25, 125, '2025-03-12', NULL);

-- USAGE OF SELECT COMMAND
SELECT COUNT(*) FROM Books;
SELECT COUNT(*) FROM Students;
SELECT COUNT(*) FROM IssuedBooks;

-- USAGE OF ON, JOIN, WHERE CLAUSES
SELECT s.Student_name, b.Book_Title, i.issue_date
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.Book_id
WHERE i.return_date IS NULL
AND i.issue_date < CURRENT_DATE - INTERVAL 14 DAY;

-- COUNT, JOIN, GROUPBY
SELECT b.Category, COUNT(*) AS total_borrowed
FROM Books b
JOIN IssuedBooks i ON b.Book_id = i.book_id
GROUP BY b.Category;



SELECT s.Student_name, b.Book_Title, b.Category, i.issue_date, i.return_date
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.Book_id;

-- WHERE, JOIN COMMANDS
SELECT s.Student_name, b.Book_Title
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.Book_id
WHERE i.return_date IS NULL;


SELECT s.Student_name, b.Book_Title,
       DATEDIFF(CURRENT_DATE, i.issue_date) - 14 AS penalty_days
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.Book_id
WHERE i.return_date IS NULL
AND DATEDIFF(CURRENT_DATE, i.issue_date) > 14;

-- JOIN, GROUPBY COMMANDS
SELECT b.Category, COUNT(*) AS total_borrowed
FROM Books b
JOIN IssuedBooks i ON b.Book_id = i.book_id
GROUP BY b.Category
ORDER BY total_borrowed DESC;

-- WHERE CLAUSE USAGE
SELECT * FROM Students
WHERE last_activity < CURRENT_DATE - INTERVAL 3 YEAR;

-- Update student email
UPDATE Students
SET Email = 'akash_new@gmail.com'
WHERE student_id = 101;

-- Update return date
UPDATE IssuedBooks
SET return_date = '2025-03-25'
WHERE issue_id = 1;

-- Step 1: Delete from child table FIRST
DELETE FROM IssuedBooks
WHERE student_id = 125;

-- Step 2: Now delete from parent table
DELETE FROM Students
WHERE student_id = 125;

-- Add new column
ALTER TABLE Students
ADD Phone VARCHAR(15);

-- Modify column
ALTER TABLE Books
MODIFY Book_Title VARCHAR(150);

-- Drop column
ALTER TABLE Students
DROP COLUMN Phone;

-- Top 5 recently issued books
SELECT * FROM IssuedBooks
ORDER BY issue_date DESC
LIMIT 5;

-- Categories with more than 3 books issued
SELECT b.Category, COUNT(*) AS total
FROM Books b
JOIN IssuedBooks i ON b.Book_id = i.book_id
GROUP BY b.Category
HAVING COUNT(*) > 3;

-- Unique categories
SELECT DISTINCT Category FROM Books;

-- Students who borrowed books
SELECT Student_name
FROM Students
WHERE student_id IN (
    SELECT student_id FROM IssuedBooks
);

-- Create view for issued books
CREATE VIEW Issued_View AS
SELECT s.Student_name, b.Book_Title, i.issue_date
FROM IssuedBooks i
JOIN Students s ON i.student_id = s.student_id
JOIN Books b ON i.book_id = b.Book_id;

-- Use view
SELECT * FROM Issued_View;

-- Show status of books
SELECT issue_id,
CASE
    WHEN return_date IS NULL THEN 'Not Returned'
    ELSE 'Returned'
END AS Status
FROM IssuedBooks;