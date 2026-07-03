PRAGMA foreign_keys = ON;

-- TODO 1:
-- Select all courses.
    SELECT * FROM course;
-- TODO 2:
-- Select all students.
    SELECT * FROM student;
-- TODO 3:
-- Select students older than 20.
    SELECT * FROM student
    WHERE age > 20;
-- TODO 4:
-- Show student names together with course names.
    SELECT student.name, course.name
-- TODO 5:
-- Count how many students are in each course.
    SELECT COUNT(student.id) AS student_count, course.name
-- TODO 6:
-- Update the first students age.
    UPDATE student
    SET age = 21
    WHERE id = 1;
-- Check the update.
    SELECT * FROM student
    WHERE id = 1;
-- TODO 7:
-- Move second student to a different course.
    UPDATE student
    SET course_id = 1
    Where id = 2;
-- Check the update using JOIN.
    SELECT student.id, student.name, course.name, course.id
    FROM student
    JOIN course ON student.course_id = course.id;
-- TODO 8:
-- Delete one student.
    DELETE FROM student
    WHERE id = 1;
-- TODO 9:
-- Check the final result.
   SELECT * FROM student;