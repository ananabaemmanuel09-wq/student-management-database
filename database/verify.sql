
USE student_management;

DESCRIBE students;
DESCRIBE courses;
DESCRIBE enrollments;

SELECT * FROM students;
SELECT * FROM courses;
SELECT * FROM enrollments;

SELECT
    students.student_name,
    courses.course_name,
    enrollments.enrollment_date
FROM enrollments
JOIN students
    ON enrollments.student_id = students.student_id
JOIN courses
    ON enrollments.course_id = courses.course_id;
