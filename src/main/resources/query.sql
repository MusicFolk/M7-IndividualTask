PRAGMA foreign_keys = ON;

-- Select all courses.
SELECT * FROM courses;

-- Select all students.
SELECT * FROM students;

-- Select students older than 20.
SELECT * FROM students
WHERE age > 20;

-- Show student names together with course names.
SELECT students.name, courses.course_name
FROM students
JOIN courses ON students.course_id = courses.course_id;

-- Count how many students are in each course.
SELECT courses.course_name, COUNT(students.student_id) AS student_count
FROM courses
LEFT JOIN students ON students.course_id = courses.course_id
GROUP BY courses.course_id;

-- Update the first student's age.
UPDATE students
SET age = 21
WHERE student_id = 1;

-- Check the update.
SELECT * FROM students
WHERE student_id = 1;

-- Move the second student to a different course.
UPDATE students
SET course_id = 3
WHERE student_id = 2;

-- Check the update using JOIN.
SELECT students.student_id, students.name, courses.course_name, courses.course_id
FROM students
JOIN courses ON students.course_id = courses.course_id;

-- Delete one student.
DELETE FROM students
WHERE student_id = 1;

-- Check the final result.
SELECT * FROM students;
