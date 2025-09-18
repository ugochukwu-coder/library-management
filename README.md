# Library Management System

## Overview
This project is a **Library Management System** database implemented in **MySQL**.  
It manages **Users, Books, Authors, Categories, and Borrowed Books**, allowing you to track library members and the books they borrow.  

The database includes **sample data** for testing purposes.

---

## Database Structure

### Tables

1. **Users** – Stores library members.  
   - Columns: `UserID`, `FirstName`, `LastName`, `Email`, `PhoneNumber`, `MembershipDate`  
   
2. **Categories** – Stores book categories.  
   - Columns: `CategoryID`, `CategoryName`  
   
3. **Authors** – Stores authors of books.  
   - Columns: `AuthorID`, `AuthorName`  
   
4. **Books** – Stores library books.  
   - Columns: `BookID`, `Title`, `ISBN`, `PublishedYear`, `CategoryID`, `AuthorID`  
   - Foreign Keys:  
     - `CategoryID` → `Categories(CategoryID)`  
     - `AuthorID` → `Authors(AuthorID)`  
   
5. **BorrowedBooks** – Tracks which books are borrowed by which users.  
   - Columns: `BorrowID`, `UserID`, `BookID`, `BorrowDate`, `ReturnDate`  
   - Foreign Keys:  
     - `UserID` → `Users(UserID)`  
     - `BookID` → `Books(BookID)`  

---

## Sample Data
The database comes with **pre-populated sample data**:

- **Categories:** Fiction, Non-Fiction, Science, History, Technology  
- **Authors:** J.K. Rowling, Yuval Noah Harari, Stephen Hawking, George Orwell  
- **Books:**  
  - *Harry Potter and the Sorcerer’s Stone*  
  - *Sapiens: A Brief History of Humankind*  
  - *A Brief History of Time*  
  - *1984*  
- **Users:** John Doe, Jane Smith  
- **BorrowedBooks:** Sample borrowing records for testing  

---

## Setup Instructions

1. **Install MySQL** on your system if not already installed.

2. **Open MySQL Command Line** or a tool like **phpMyAdmin** or **MySQL Workbench**.

3. **Run the SQL file**:
   - Copy the contents of the SQL script into MySQL or import the file directly.  
   - This will:
     1. Create the `LibraryDB` database  
     2. Create all necessary tables  
     3. Insert sample data  

4. **Verify the database**:
```sql
USE LibraryDB;
SELECT * FROM Users;
SELECT * FROM Books;
SELECT * FROM BorrowedBooks;
