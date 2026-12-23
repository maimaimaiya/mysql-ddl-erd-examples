-- University Course Enrollment System (5 tables, MySQL 8.0+)
-- Covers instructors, courses, students, semester sections, and M:N enrollments with grades

CREATE TABLE instructors (
  instructor_id INT PRIMARY KEY AUTO_INCREMENT,
  email VARCHAR(160) NOT NULL UNIQUE,
  full_name VARCHAR(120) NOT NULL,
  department VARCHAR(100) NOT NULL
);

CREATE TABLE courses (
  course_id INT PRIMARY KEY AUTO_INCREMENT,
  course_code VARCHAR(20) NOT NULL UNIQUE,
  title VARCHAR(160) NOT NULL,
  credits TINYINT NOT NULL,
  CHECK (credits BETWEEN 1 AND 10)
);

CREATE TABLE course_sections (
  section_id INT PRIMARY KEY AUTO_INCREMENT,
  course_id INT NOT NULL,
  instructor_id INT NOT NULL,
  term VARCHAR(20) NOT NULL,
  capacity SMALLINT NOT NULL DEFAULT 30,
  FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE RESTRICT,
  FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id) ON DELETE RESTRICT,
  UNIQUE KEY uq_course_term_instructor (course_id, term, instructor_id)
);

CREATE TABLE students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  student_no VARCHAR(30) NOT NULL UNIQUE,
  email VARCHAR(160) NOT NULL UNIQUE,
  full_name VARCHAR(120) NOT NULL,
  enrollment_year SMALLINT NOT NULL
);

CREATE TABLE enrollments (
  section_id INT NOT NULL,
  student_id INT NOT NULL,
  enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  grade VARCHAR(4) NULL,
  PRIMARY KEY (section_id, student_id),
  FOREIGN KEY (section_id) REFERENCES course_sections(section_id) ON DELETE CASCADE,
  FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE RESTRICT
);
