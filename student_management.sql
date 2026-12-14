
-- =========================================
-- STUDENT MANAGEMENT SYSTEM
-- Database: student_management
-- Database Software: MySQL (Laragon)
-- =========================================


-- SECTION 1: DDL
-- Create the database

CREATE DATABASE student_management;

USE student_management;


-- Create the students table

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department VARCHAR(100)
);


-- Create the courses table

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);


-- Create the enrollments table

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE,

    FOREIGN KEY (student_id)
        REFERENCES students(student_id),

    FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);


-- Modify the students table

ALTER TABLE students
ADD phone_number VARCHAR(20);


-- SECTION 2: DML
-- Insert student records

INSERT INTO students
(student_name, email, department)
VALUES
('John Smith', 'john@example.com', 'Computer Science'),
('Mary Johnson', 'mary@example.com', 'Information Systems'),
('David Brown', 'david@example.com', 'Computer Science');


-- Insert course records

INSERT INTO courses (course_name, credits)
VALUES
('Database Systems', 3),
('Computer Networks', 3),
('Software Engineering', 4);


-- Insert enrollment records

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-12-01'),
(2, 2, '2026-12-02'),
(3, 3, '2026-12-03');


-- SECTION 3: DQL
-- Display all students

SELECT * FROM students;


-- Display all courses

SELECT * FROM courses;


-- Display all enrollments

SELECT * FROM enrollments;


-- Combine information from three tables

SELECT
    students.student_name,
    courses.course_name,
    enrollments.enrollment_date
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;


-- SECTION 4: UPDATE
-- Change John's department

UPDATE students
SET department = 'Software Engineering'
WHERE student_id = 1;


-- Verify the update

SELECT * FROM students
WHERE student_id = 1;


-- SECTION 5: DELETE
-- Delete the third enrollment record

DELETE FROM enrollments
WHERE enrollment_id = 3;


-- Verify the deletion

SELECT * FROM enrollments;


-- =========================================
-- END OF STUDENT MANAGEMENT SYSTEM
-- =========================================
