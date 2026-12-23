-- Library Management System (5 tables, MySQL 8.0+)
-- Covers 1:N (books -> loans, members -> loans) and M:N (books <-> authors via book_authors)

CREATE TABLE authors (
  author_id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(120) NOT NULL,
  country VARCHAR(80),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE books (
  book_id INT PRIMARY KEY AUTO_INCREMENT,
  isbn VARCHAR(20) NOT NULL UNIQUE,
  title VARCHAR(200) NOT NULL,
  published_year SMALLINT,
  total_copies INT NOT NULL DEFAULT 1,
  CHECK (total_copies >= 0)
);

CREATE TABLE book_authors (
  book_id INT NOT NULL,
  author_id INT NOT NULL,
  author_order TINYINT NOT NULL DEFAULT 1,
  PRIMARY KEY (book_id, author_id),
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);

CREATE TABLE members (
  member_id INT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(160) NOT NULL UNIQUE,
  full_name VARCHAR(120) NOT NULL,
  joined_date DATE NOT NULL,
  status ENUM('active', 'suspended') NOT NULL DEFAULT 'active'
);

CREATE TABLE loans (
  loan_id INT PRIMARY KEY AUTO_INCREMENT,
  book_id INT NOT NULL,
  member_id INT NOT NULL,
  borrowed_at DATE NOT NULL,
  due_date DATE NOT NULL,
  returned_at DATE NULL,
  FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE RESTRICT,
  FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE RESTRICT,
  INDEX idx_loans_active (member_id, returned_at)
);
