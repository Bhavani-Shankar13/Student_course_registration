-- Create Database
CREATE DATABASE StudentCourseDB;
USE StudentCourseDB;

-- Students Table
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50)
);

-- Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    credits INT
);

-- Enrollments Table (Many-to-Many relationship)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- Insert Sample Data
INSERT INTO Students (name, email, department) VALUES
('Amit Sharma', 'amit.sharma@example.com', 'Computer Science'),
('Priya Rao', 'priya.rao@example.com', 'Electronics'),
('Rahul Verma', 'rahul.verma@example.com', 'IT');

INSERT INTO Courses (course_name, credits) VALUES
('Java Full Stack Development', 4),
('Database Management Systems', 3),
('Web Technologies', 3);

INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-08-01'),
(1, 2, '2025-08-05'),
(2, 1, '2025-08-03'),
(3, 3, '2025-08-04');

-- Queries

-- 1. List all students enrolled in Java Full Stack Development
SELECT s.name, s.email
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Java Full Stack Development';

-- 2. Count number of students in each course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- 3. Get all courses enrolled by a specific student (e.g., Amit Sharma)
SELECT c.course_name, c.credits
FROM Courses c
JOIN Enrollments e ON c.course_id = e.course_id
JOIN Students s ON s.student_id = e.student_id
WHERE s.name = 'Amit Sharma';