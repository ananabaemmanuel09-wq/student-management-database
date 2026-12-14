
USE student_management;

INSERT INTO students
(student_name, email, department)
VALUES
('John Smith', 'john@example.com', 'Computer Science'),
('Mary Johnson', 'mary@example.com', 'Information Systems'),
('David Brown', 'david@example.com', 'Computer Science');

INSERT INTO courses
(course_name, credits)
VALUES
('Database Systems', 3),
('Computer Networks', 3),
('Software Engineering', 4);

INSERT INTO enrollments
(student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-12-01'),
(2, 2, '2026-12-02'),
(3, 3, '2026-12-03');

