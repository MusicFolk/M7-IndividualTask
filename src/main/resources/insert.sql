PRAGMA foreign_keys = ON;

-- Delete students first because students depends on courses.
DELETE FROM students;
DELETE FROM courses;

-- Insert 3 courses.
INSERT INTO courses (course_id, course_name, credits)
VALUES
    (1, 'CS101', 4),
    (2, 'CS202', 3),
    (3, 'CS303', 3);

-- Insert 5 students.
INSERT INTO students (student_id, name, email, age, course_id)
VALUES
    (1, 'Alice', 'Alice@gmail.com', 18, 1),
    (2, 'Bob', 'Bob@gmail.com', 19, 2),
    (3, 'Charlie', 'CharliePuth@gmail.com', 20, 3),
    (4, 'David', 'DavidGoggins@gmail.com', 22, 1),
    (5, 'Eve', 'Eveline@gmail.com', 35, 2);
