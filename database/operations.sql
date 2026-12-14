
USE student_management;

UPDATE students
SET department = 'Software Engineering'
WHERE student_id = 1;

DELETE FROM enrollments
WHERE enrollment_id = 3;
