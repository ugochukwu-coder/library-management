-- =========================
-- Library Management System
-- =========================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- 2. Create Tables

-- 2.1 Users Table
CREATE TABLE Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber VARCHAR(15),
    MembershipDate DATE NOT NULL
);

-- 2.2 Categories Table
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);

-- 2.3 Authors Table
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    AuthorName VARCHAR(100) NOT NULL UNIQUE
);

-- 2.4 Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    ISBN VARCHAR(20) UNIQUE,
    PublishedYear YEAR,
    CategoryID INT,
    AuthorID INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE SET NULL,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE SET NULL
);

-- 2.5 BorrowedBooks Table (Many-to-Many)
CREATE TABLE BorrowedBooks (
    BorrowID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    BookID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    UNIQUE(UserID, BookID, BorrowDate)
);

-- =========================
-- 3. Insert Sample Data
-- =========================

-- 3.1 Categories
INSERT INTO Categories (CategoryName) VALUES 
('Fiction'),
('Non-Fiction'),
('Science'),
('History'),
('Technology');

-- 3.2 Authors
INSERT INTO Authors (AuthorName) VALUES
('J.K. Rowling'),
('Yuval Noah Harari'),
('Stephen Hawking'),
('George Orwell');

-- 3.3 Books
INSERT INTO Books (Title, ISBN, PublishedYear, CategoryID, AuthorID) VALUES
('Harry Potter and the Sorcerer''s Stone', '9780439708180', 1997, 1, 1),
('Sapiens: A Brief History of Humankind', '9780062316097', 2011, 2, 2),
('A Brief History of Time', '9780553380163', 1988, 3, 3),
('1984', '9780451524935', 1949, 1, 4);

-- 3.4 Users
INSERT INTO Users (FirstName, LastName, Email, PhoneNumber, MembershipDate) VALUES
('John', 'Doe', 'john@example.com', '08012345678', '2025-01-10'),
('Jane', 'Smith', 'jane@example.com', '08087654321', '2025-03-15');

-- 3.5 BorrowedBooks
INSERT INTO BorrowedBooks (UserID, BookID, BorrowDate, ReturnDate) VALUES
(1, 1, '2025-09-01', '2025-09-10'),
(2, 3, '2025-09-05', NULL);

-- =========================
-- End of LibraryDB SQL File
-- =========================
