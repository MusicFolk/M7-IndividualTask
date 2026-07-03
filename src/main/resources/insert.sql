PRAGMA foreign_keys = ON;

-- Delete students first because students depends on courses.
DELETE FROM students;
DELETE FROM courses;

-- TODO 1:
    INSERT INTO courses (course_id, course_name, credits)
    VALUES
        (1, 'CS101', 4),
        (2, 'CS202', 3),
        (3, 'CS303', 3);
-- Insert 3 courses.
-- Remember:
-- course_id is a number.
-- course_name must be present.
-- credits must be greater than 0.

-- TODO 2:
    INSERT INTO students (id, name, email, age, course_id)
    VALUES
        (1, 'Alice', '', 18, 1),
        (2, 'Bob', '', 19, 2),
        (3, 'Charlie', '', 20, 3),
        (4, 'David', '', 17, 1),
        (5, 'Eve', '', 16, 2);
-- Insert 5 students.
-- Remember:
-- id is a number.
-- name must be present.
-- email must be unique.
-- age must be 18 or older.
-- course_id must exist in the courses table.