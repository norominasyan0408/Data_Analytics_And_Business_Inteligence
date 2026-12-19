-- CREATE SCHEMA university_Noro;
use university_Noro;
-- CREATE TABLE students(
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(75) NOT NULL,
--     date_of_brith DATE NOT NULL,
--     middle_name  VARCHAR(50)
-- )

-- CREATE TABLE instructors(
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     first_name VARCHAR(50) NOT NULL,
--     last_name VARCHAR(75) NOT NULL,
--     date_of_brith DATE NOT NULL,
--     has_phd BOOL DEFAULT FALSE
-- )

-- CREATE TABLE departments(
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(50) NOT NULL
-- )

--  CREATE TABLE courses(
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     name VARCHAR(50) NOT NULL,
--     n_of_credits INT NULL DEFAULT 3,
--     department_id INT NOT NULL,

--     FOREIGN KEY(department_id)
--     REFERENCES departments(id)
-- )


--  CREATE TABLE schedules (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     course_id INT NOT NULL,
--     instructor_id INT NOT NULL,
--     start_date DATE NOT NULL,
--     end_date DATE,
    
--     FOREIGN KEY(course_id)
--     REFERENCES courses(id),
--     FOREIGN KEY(instructor_id)
--     REFERENCES instructors(id)
-- )

--  CREATE TABLE enrollments (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     scheduile_id INT NOT NULL,
--     student_id INT NOT NULL,
--     enrollment DATE NOT NULL,
--     grade DECIMAL NOT NULL,
    
--     FOREIGN KEY(student_id)
--     REFERENCES students(id),
--     FOREIGN KEY(scheduile_id)
--     REFERENCES schedules(id)
-- )

-- CREATE TABLE attendance (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     scheduile_id INT NOT NULL,
--     student_id INT NOT NULL,
--     attendance_date DATE NOT NULL,
--     status ENUM('Present', 'Absent', 'Late') NOT NULL DEFAULT 'Present',
    
--     FOREIGN KEY (scheduile_id) 
--     REFERENCES schedules(id),
--     FOREIGN KEY (student_id) 
--     REFERENCES students(id)
-- );

-- CREATE TABLE payments (
--     id INT AUTO_INCREMENT PRIMARY KEY,
--     student_id INT NOT NULL,
--     amount DECIMAL(10, 2) NOT NULL,
--     payment_date DATE NOT NULL,
--     semester VARCHAR(20) NOT NULL,
    
--     FOREIGN KEY (student_id) 
--     REFERENCES students(id)
-- );

-- INSERT INTO departments (name) VALUES 
-- ('Computer Science'),
-- ('Mathematics'),
-- ('Physics'),
-- ('Business Administration');


-- INSERT INTO instructors (first_name, last_name, date_of_brith, has_phd) VALUES 
-- ('Gor', 'Avetisyan', '1978-03-22', TRUE),
-- ('Narine', 'Mkrtchyan', '1985-07-14', TRUE),
-- ('Vahan', 'Danielyan', '1990-10-05', FALSE);


-- INSERT INTO courses (name, n_of_credits, department_id) VALUES 
-- ('Introduction to Databases', 4, 1),
-- ('Data Structures and Algorithms', 5, 1),
-- ('Linear Algebra', 3, 2),
-- ('Calculus II', 4, 2),
-- ('Quantum Physics', 4, 3),
-- ('Microeconomics', 3, 4),
-- ('Operating Systems', 4, 1),
-- ('Computer Networks', 4, 1);

-- INSERT INTO schedules (course_id, instructor_id, start_date, end_date) VALUES 
-- (1, 1, '2026-09-01', '2026-12-20'), 
-- (2, 1, '2026-09-01', '2026-12-20'), 
-- (3, 2, '2026-09-01', '2026-12-20'), 
-- (4, 2, '2026-09-01', '2026-12-20'), 
-- (5, 3, '2026-09-01', '2026-12-20'), 
-- (7, 1, '2026-09-01', '2026-12-20'); 


-- INSERT INTO students (first_name, last_name, date_of_brith, middle_name) VALUES 
-- ('Anna', 'Petrosyan', '2004-05-12', 'Ashot'),
-- ('Armen', 'Sargsyan', '2003-11-20', 'Vardan'),
-- ('Mariam', 'Gevorgyan', '2005-02-15', NULL),
-- ('Davit', 'Harutyunyan', '2004-09-08', 'Karen'),
-- ('Lilit', 'Khachatryan', '2003-12-30', 'Levon'),
-- ('Tigran', 'Martirosyan', '2004-01-19', 'Armen'),
-- ('Ani', 'Vardanyan', '2005-06-25', 'Samvel'),
-- ('Hayk', 'Minasyan', '2003-08-10', NULL),
-- ('Sona', 'Avetisyan', '2004-12-04', 'Gevorg'),
-- ('Vahagn', 'Stepanyan', '2003-04-17', 'Tigran'),
-- ('David', 'Melkonyan', '2004-07-11', 'Aram'),
-- ('Milena', 'Sargsyan', '2005-03-30', 'Karen'),
-- ('Gor', 'Sahakyan', '2003-09-14', NULL),
-- ('Inna', 'Grigoryan', '2004-11-02', 'Vigen'),
-- ('Narek', 'Karapetyan', '2003-01-25', 'Artur');


-- INSERT INTO enrollments (scheduile_id, student_id, enrollment, grade) VALUES 
-- (1, 1, '2026-09-03', 95.5),
-- (1, 2, '2026-09-03', 82.0),
-- (2, 1, '2026-09-04', 88.0),
-- (3, 3, '2026-09-03', 91.0),
-- (4, 4, '2026-09-03', 76.5),
-- (5, 5, '2026-09-05', 85.0),
-- (1, 6, '2026-09-03', 78.0),
-- (2, 6, '2026-09-04', 85.5),
-- (3, 7, '2026-09-03', 92.0),
-- (1, 8, '2026-09-03', 60.0),
-- (4, 8, '2026-09-03', 74.0),
-- (5, 9, '2026-09-05', 88.5),
-- (2, 10, '2026-09-04', 95.0),
-- (6, 11, '2026-09-03', 89.0),
-- (6, 12, '2026-09-03', 91.5),
-- (3, 13, '2026-09-03', 67.0),
-- (4, 14, '2026-09-03', 83.0),
-- (1, 15, '2026-09-03', 94.0);

-- INSERT INTO attendance (scheduile_id, student_id, attendance_date, status) VALUES 
-- (1, 1, '2026-09-05', 'Present'),
-- (1, 2, '2026-09-05', 'Absent'),
-- (2, 1, '2026-09-06', 'Present'),
-- (3, 3, '2026-09-05', 'Late'),
-- (4, 4, '2026-09-07', 'Present'),
-- (6, 11, '2026-09-05', 'Present'),
-- (6, 12, '2026-09-05', 'Present');


-- INSERT INTO payments (student_id, amount, payment_date, semester) VALUES 
-- (1, 250000.00, '2026-08-25', 'Fall 2026'),
-- (2, 250000.00, '2026-08-28', 'Fall 2026'),
-- (3, 150000.00, '2026-09-01', 'Fall 2026'),
-- (4, 250000.00, '2026-08-20', 'Fall 2026'),
-- (5, 250000.00, '2026-08-26', 'Fall 2026'),
-- (6, 250000.00, '2026-08-22', 'Fall 2026'),
-- (7, 250000.00, '2026-08-24', 'Fall 2026'),
-- (8, 120000.00, '2026-08-30', 'Fall 2026'),
-- (9, 250000.00, '2026-08-27', 'Fall 2026'),
-- (10, 250000.00, '2026-08-21', 'Fall 2026'),
-- (11, 250000.00, '2026-08-25', 'Fall 2026'),
-- (12, 250000.00, '2026-08-26', 'Fall 2026'),
-- (13, 200000.00, '2026-08-29', 'Fall 2026'),
-- (14, 250000.00, '2026-08-23', 'Fall 2026'),
-- (15, 250000.00, '2026-08-22', 'Fall 2026');








