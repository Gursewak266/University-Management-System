-- Create Database
CREATE DATABASE UniversityManagementSystem;
USE UniversityManagementSystem;


-- Dropping existing tables
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Instructors;


-- Tables Creation
-- Creating Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    date_of_birth DATE
);

-- Creating Instructors Table
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department VARCHAR(100) NOT NULL
);

-- Creating Creating Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Creating Enrollments Table
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


-- Data Insertion
-- Inserting into Students
INSERT INTO Students (name, email, phone, date_of_birth) VALUES
('Amit Sharma', 'amit.sharma@gmail.com', '9876543210', '2001-05-14'),
('Priya Verma', 'priya.verma@gmail.com', '9123456780', '2000-08-22'),
('Rahul Mehta', 'rahul.mehta@gmail.com', '9988776655', '2002-01-10'),
('Sneha Kapoor', 'sneha.kapoor@gmail.com', '9871234567', '2001-12-03'),
('Arjun Singh', 'arjun.singh@gmail.com', '9090909090', '1999-07-19'),
('Neha Gupta', 'neha.gupta@gmail.com', '9812345678', '2000-03-25'),
('Rohit Das', 'rohit.das@gmail.com', '9765432109', '2001-09-11'),
('Kavya Nair', 'kavya.nair@gmail.com', '9654321098', '2002-06-30'),
('Vikram Patel', 'vikram.patel@gmail.com', '9543210987', '1999-11-05'),
('Ananya Roy', 'ananya.roy@gmail.com', '9432109876', '2001-04-17');

-- Inserting into Instructors
INSERT INTO Instructors (name, email, department) VALUES
('Dr. Rajesh Kumar', 'rajesh.kumar@univ.edu', 'Computer Science'),
('Dr. Anjali Menon', 'anjali.menon@univ.edu', 'Information Technology'),
('Dr. Vivek Sharma', 'vivek.sharma@univ.edu', 'Mathematics'),
('Dr. Sunita Rao', 'sunita.rao@univ.edu', 'Physics'),
('Dr. Karan Malhotra', 'karan.malhotra@univ.edu', 'Management'),
('Dr. Meera Iyer', 'meera.iyer@univ.edu', 'Data Science'),
('Dr. Suresh Pillai', 'suresh.pillai@univ.edu', 'Electronics'),
('Dr. Pooja Bansal', 'pooja.bansal@univ.edu', 'Economics'),
('Dr. Rakesh Gupta', 'rakesh.gupta@univ.edu', 'Statistics'),
('Dr. Neelam Joshi', 'neelam.joshi@univ.edu', 'Artificial Intelligence');

-- Inserting into Courses
INSERT INTO Courses (course_name, credits, instructor_id) VALUES
('Database Management Systems', 4, 1),
('Data Structures', 3, 1),
('Operating Systems', 4, 2),
('Linear Algebra', 3, 3),
('Quantum Physics', 4, 4),
('Business Management', 3, 5),
('Machine Learning', 4, 6),
('Digital Electronics', 3, 7),
('Microeconomics', 3, 8),
('Statistical Methods', 4, 9);

-- Inserting into Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date, grade) VALUES
(1, 1, '2025-01-10', 'A'),
(2, 2, '2025-01-12', 'B'),
(3, 3, '2025-01-15', 'A'),
(4, 4, '2025-01-18', 'B'),
(5, 5, '2025-01-20', 'C'),
(6, 6, '2025-01-22', 'A'),
(7, 7, '2025-01-25', 'B'),
(8, 8, '2025-01-27', 'A'),
(9, 9, '2025-01-29', 'C'),
(10, 10, '2025-02-01', 'B');


-- Viewing all records each table
SELECT * FROM Students;

SELECT * FROM Instructors;

SELECT * FROM Courses;

SELECT * FROM Enrollments;


-- CRUD operations
-- CREATING OPERATIONS 
INSERT INTO Students (name, email, phone, date_of_birth)
VALUES ('Riya Sen', 'riya.sen@gmail.com', '9001122334', '2002-02-14');
SELECT * FROM Students;

-- UPDATING OPERATIONS
UPDATE Students
SET phone = '9999999999'
WHERE student_id = 1;
SELECT * FROM Students;

-- DELETING Enrollments
DELETE FROM Enrollments
WHERE enrollment_id = 10;
SELECT * FROM Enrollments;


-- JOIN QUERIES
-- Student with their enrolled courses
SELECT s.name AS student_name, c.course_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id;

-- Courses with instructor names
SELECT c.course_name, i.name AS instructor_name
FROM Courses c
JOIN Instructors i ON c.instructor_id = i.instructor_id;


-- AGGREGATION QUERIES
-- Count students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Maximum and minimum credits among courses
SELECT MAX(credits) AS max_credits,
       MIN(credits) AS min_credits
FROM Courses;


-- FILTERING QUERIES
-- Students with grade A
SELECT s.name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
WHERE e.grade = 'A';

-- Courses with more than 3 credits
SELECT * FROM Courses
WHERE credits > 3;


-- ORDER BY AND GROUPING
-- List students ordered by name
SELECT * FROM Students
ORDER BY name ASC;

-- Total enrollments per student
SELECT s.name, COUNT(e.course_id) AS total_courses
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
GROUP BY s.name;


-- COMPLEX QUERY
-- Show student, course, instructor together
SELECT s.name AS student_name,
       c.course_name,
       i.name AS instructor_name,
       e.grade
FROM Enrollments e
JOIN Students s ON e.student_id = s.student_id
JOIN Courses c ON e.course_id = c.course_id
JOIN Instructors i ON c.instructor_id = i.instructor_id;

-- Instructor with total number of courses they teach
SELECT i.name AS instructor_name, COUNT(c.course_id) AS total_courses
FROM Instructors i
LEFT JOIN Courses c ON i.instructor_id = c.instructor_id
GROUP BY i.name;

