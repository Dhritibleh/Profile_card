CREATE TABLE students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

INSERT into students VALUES
(1001,'Bill',19,'Computer Science',9.1),
(1002,'Joe',20,'Computer Science',8.5),
(1003,'Andy',20,'AIML',8.7),
(1004,'Julie',20,'AIML',9.3),
(1005,'Amy',19,'Electronics',8.2),
(1006,'Peter',20,'Electronics',8.9),
(1007,'James',19,'Mechanical',7.8),
(1008,'Bob',20,'Mechanical',8.7);

CREATE TABLE departments (
  department_id INTEGER PRIMARY KEY,
  department_name TEXT
);
  
INSERT INTO departments VALUES 
(1,'Computer Science'),
(2,'AIML'),
(3,'Electronics'),
(4,'Mechanical');
  
CREATE TABLE courses (
  course_id INTEGER PRIMARY KEY,
  course_name TEXT,
  department_id INTEGER,
  FOREIGN KEY (department_id)
  REFERENCES departments(department_id)
);
    
INSERT INTO courses VALUES
(101,'Python programming',1),
(102,'C programming',1),
(103,'AI',2),
(104,'Machine learning algorithms',2),
(105,'Circuit design',3),
(106,'Embedded systems',3),
(107,'Engineering Mechanics',4),
(108,'CAED',4);
    
SELECT * FROM students;
SELECT * from departments;
SELECT * FROM courses;
     
--1.Basic Queries     
-- Retrieve all columns for all students
SELECT * FROM students;

-- Retrieve only student names and CGPAs
SELECT name, cgpa FROM students;

-- Filter students with CGPA greater than 8.0
SELECT * FROM students WHERE cgpa > 8.0;     
 
 
--2.Aggregate Functions
SELECT AVG(cgpa) FROM students;
SELECT MAX(cgpa) FROM students;
SELECT MIN(cgpa) FROM students;
SELECT SUM(cgpa) FROM students;
 
 
--3.GROUP BY Queries
-- Count students in each department
SELECT department, COUNT(*)
FROM students
GROUP BY department;

-- Find average CGPA by department
SELECT department, AVG(cgpa)
FROM students
GROUP BY department;