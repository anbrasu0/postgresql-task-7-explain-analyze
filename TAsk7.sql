CREATE TABLE explain_courses(
 course_id INT PRIMARY KEY,
 course_name VARCHAR (100)
);

CREATE TABLE explain_students(
 student_id INT PRIMARY KEY,
 student_name VARCHAR(100),
 email VARCHAR(100),
 city VARCHAR(50)
);

CREATE TABLE explain_enrollments(
 enrollment_id INT PRIMARY KEY,
 student_id INT REFERENCES explain_students(student_id),
 course_id INT REFERENCES explain_courses(course_id)
);

INSERT INTO explain_courses
SELECT i,'course'|| i
FROM generate_series(1,10) AS i;

INSERT INTO explain_students
SELECT
 i,
 'Student'|| i || '@gmail.com',
 CASE
  WHEN i%2 =0 THEN 'Erode'
  ELSE 'Salem'
 END
FROM generate_series(1,10000) AS i;

INSERT INTO explain_enrollments
SELECT
 i,
 i,
 ((i-1) % 10)+1
FROM generate_series(1,10000) AS i;

CREATE INDEX idx_student_email
ON explain_students(email);

CREATE INDEX idx_enrollment_student
ON explain_enrollments(student_id);

ANALYZE explain_students;
ANALYZE explain_courses;
ANALYZE explain_enrollments;

EXPLAIN ANALYZE
SELECT *
FROM explain_students
WHERE city = 'Erode';

EXPLAIN ANALYZE
SELECT * 
FROM explain_students
WHERE email = 'student7777@gmail.com';

EXPLAIN ANALYZE
SELECT
 s.student_name,
 c.course_name
FROM explain_students s
JOIN explain_enrollments e
ON s.student_id = e.student_id
JOIN explain_courses c 
ON e.course_id = c.course_id
WHERE s.student_id = 7777;

EXPLAIN ANALYZE
SELECT
 s.student_name,
 e.course_id
FROM explain_students s
JOIN explain_enrollments e
ON s.student_id = e.student_id
WHERE e.student_id = 7777;

EXPLAIN ANALYZE
SELECT 
 c.course_name,
 COUNT(e.enrollment_id) AS total_students
FROM explain_courses c
JOIN explain_enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER by c.course_name;