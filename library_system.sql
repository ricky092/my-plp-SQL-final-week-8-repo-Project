-- Library Management System Database
-- Created by [Ridwan Ajijolaanobi]
-- Date: [2025-09-24]

-- Step 1: Create the Database
CREATE DATABASE library_management_system;
USE library_management_system;

-- Step 2: Create Tables with Proper Constraints

-- Table 1: Members (People who borrow books)
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,        -- Unique identifier for each member
    first_name VARCHAR(50) NOT NULL,                 -- Required first name
    last_name VARCHAR(50) NOT NULL,                  -- Required last name
    email VARCHAR(100) UNIQUE NOT NULL,              -- Unique email address
    phone VARCHAR(15),                               -- Optional phone number
    registration_date DATE NOT NULL,                 -- When they joined
    membership_status ENUM('Active', 'Inactive') DEFAULT 'Active'
);

-- Table 2: Authors (Book authors)
CREATE TABLE authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    author_name VARCHAR(100) NOT NULL UNIQUE,        -- Unique author name
    nationality VARCHAR(50)
);

-- Table 3: Categories (Book categories/genres)
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,       -- Unique category name
    description TEXT
);

-- Table 4: Books (The main book inventory)
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,                     -- Book title (required)
    isbn VARCHAR(13) UNIQUE NOT NULL,               -- Unique ISBN number
    publication_year INT,
    publisher VARCHAR(100),
    total_copies INT NOT NULL DEFAULT 1,            -- How many copies we have
    available_copies INT NOT NULL DEFAULT 1,        -- How many are available
    CHECK (available_copies <= total_copies)        -- Validation constraint
);

-- Table 5: Book-Authors (Many-to-Many relationship bridge table)
CREATE TABLE book_authors (
    book_id INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),               -- Composite primary key
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);

-- Table 6: Book-Categories (Many-to-Many relationship bridge table)
CREATE TABLE book_categories (
    book_id INT,
    category_id INT,
    PRIMARY KEY (book_id, category_id),             -- Composite primary key
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

-- Table 7: Borrowings (Tracking who borrows what)
CREATE TABLE borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,                      -- When book was borrowed
    due_date DATE NOT NULL,                         -- When it should be returned
    return_date DATE,                               -- When it was returned (NULL if not returned)
    status ENUM('Borrowed', 'Returned', 'Overdue') DEFAULT 'Borrowed',
    
    -- Foreign key constraints
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id),
    
    -- Check constraint for logical dates
    CHECK (due_date > borrow_date),
    CHECK (return_date IS NULL OR return_date >= borrow_date)
);