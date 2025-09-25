CREATE DATABASE LibraryDB;
USE LibraryDB;

CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Quantity INT
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Course VARCHAR(50),
    Year INT
);

CREATE TABLE Issued_Books (
    IssueID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT,
    BookID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Books (Title, Author, Genre, Quantity) VALUES
('Introduction to SQL', 'James Smith', 'Database', 5),
('Data Structures in C', 'E. Horowitz', 'Programming', 4),
('Operating System Concepts', 'Silberschatz', 'OS', 3),
('Python Crash Course', 'Eric Matthes', 'Programming', 6),
('Computer Networks', 'Tanenbaum', 'Networking', 2);

INSERT INTO Students (Name, Course, Year) VALUES
('Anand Shelke', 'Computer Engineering', 2),
('Priya Patil', 'IT Engineering', 3),
('Rahul Deshmukh', 'Mechanical', 1),
('Sneha Joshi', 'Computer Engineering', 2),
('Kiran Pawar', 'Civil Engineering', 4);

INSERT INTO Issued_Books (StudentID, BookID, IssueDate, ReturnDate) VALUES
(1, 1, '2025-09-01', '2025-09-10'),
(2, 2, '2025-09-03', NULL),
(3, 3, '2025-09-05', '2025-09-15'),
(4, 4, '2025-09-08', NULL),
(5, 5, '2025-09-09', NULL);

SELECT * FROM Books;

SELECT * FROM Students;

SELECT i.IssueID, s.Name, b.Title, i.IssueDate, i.ReturnDate
FROM Issued_Books i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID;

SELECT s.Name, b.Title, i.IssueDate
FROM Issued_Books i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID
WHERE i.ReturnDate IS NULL;

SELECT s.Name, COUNT(i.BookID) AS TotalBooksIssued
FROM Issued_Books i
JOIN Students s ON i.StudentID = s.StudentID
GROUP BY s.Name;

SELECT b.Title, COUNT(i.BookID) AS IssueCount
FROM Issued_Books i
JOIN Books b ON i.BookID = b.BookID
GROUP BY b.Title
ORDER BY IssueCount DESC
LIMIT 1;
