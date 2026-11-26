CREATE DATABASE IF NOT EXISTS dbms_practical;
USE dbms_practical;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT,
    department_name VARCHAR(60) NOT NULL,
    office_code CHAR(4) UNIQUE,
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (department_id)
);
CREATE TABLE students (
    student_id INT AUTO_INCREMENT,
    first_name VARCHAR(40) NOT NULL,
    last_name VARCHAR(40) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone CHAR(10),
    age TINYINT UNSIGNED,
    date_of_birth DATE,
    admission_time TIME,
    admission_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    graduation_year YEAR,
    gender ENUM('Female', 'Male', 'Other', 'Prefer not to say') DEFAULT 'Prefer not to say',
    hobbies SET('Reading', 'Music', 'Sports', 'Gaming', 'Travel'),
    fees DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    attendance_percent DECIMAL(5,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    notes TEXT,
    profile JSON,
    department_id INT,
    PRIMARY KEY (student_id),
    CONSTRAINT chk_student_age CHECK (age IS NULL OR age BETWEEN 15 AND 80),
    CONSTRAINT chk_fees CHECK (fees >= 0),
    CONSTRAINT chk_attendance CHECK (attendance_percent BETWEEN 0 AND 100),
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);
CREATE TABLE enrollments (
    enrollment_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_name VARCHAR(80) NOT NULL,
    enrolled_on DATE NOT NULL,
    score DECIMAL(5,2),
    status ENUM('Enrolled', 'Completed', 'Withdrawn') DEFAULT 'Enrolled',
    CONSTRAINT chk_score CHECK (score IS NULL OR score BETWEEN 0 AND 100),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE
);
DESCRIBE departments;
DESCRIBE students;
DESCRIBE enrollments;
SHOW TABLES;
INSERT INTO departments (department_name, office_code) VALUES
('Computer Science', 'CS01'),
('Data Analytics', 'DA01'),
('Business', 'BU01');
INSERT INTO students
(first_name, last_name, email, phone, age, date_of_birth, admission_time,
 graduation_year, gender, hobbies, fees, attendance_percent, is_active,
 notes, profile, department_id)
VALUES
('Aarav', 'Shah', 'aarav.shah@example.com', '9876543210', 20, '2006-02-14',
 '09:30:00', 2028, 'Male', 'Reading,Music', 25000.00, 92.50, TRUE,
 'Interested in web development', JSON_OBJECT('city','Surat','level','Beginner'), 1),
('Diya', 'Patel', 'diya.patel@example.com', '9876543211', 19, '2007-07-09',
 '10:00:00', 2029, 'Female', 'Music,Travel', 22000.00, 88.00, TRUE,
 'Good class participation', JSON_OBJECT('city','Surat','level','Intermediate'), 1),
('Kabir', 'Desai', 'kabir.desai@example.com', '9876543212', 22, '2004-11-21',
 '11:15:00', 2027, 'Male', 'Sports,Gaming', 18000.00, 71.50, TRUE,
 'Practising SQL', JSON_OBJECT('city','Navsari','level','Intermediate'), 2),
('Meera', 'Joshi', 'meera.joshi@example.com', '9876543213', 21, '2005-05-03',
 '09:00:00', 2027, 'Female', 'Reading,Travel', 30000.00, 96.00, TRUE,
 'Interested in analytics', JSON_OBJECT('city','Surat','level','Advanced'), 2),
('Ishaan', 'Trivedi', 'ishaan.trivedi@example.com', '9876543214', 18, '2008-01-18',
 '12:00:00', 2030, 'Male', 'Gaming,Music', 15000.00, 65.00, FALSE,
 'Needs attendance follow-up', JSON_OBJECT('city','Bardoli','level','Beginner'), 3),
('Anaya', 'Rana', 'anaya.rana@example.com', '9876543215', 23, '2003-09-12',
 '10:45:00', 2026, 'Female', 'Sports,Reading', 27000.00, 82.00, TRUE,
 'Preparing for placement', JSON_OBJECT('city','Surat','level','Advanced'), 1),
('Vivaan', 'Mehta', 'vivaan.mehta@example.com', '9876543216', 20, '2006-12-01',
 '09:15:00', 2028, 'Male', 'Travel,Gaming', 20000.00, 77.00, TRUE,
 'Enjoys group projects', JSON_OBJECT('city','Vapi','level','Beginner'), 3),
('Sara', 'Khan', 'sara.khan@example.com', '9876543217', 19, '2007-03-27',
 '11:30:00', 2029, 'Female', 'Music,Reading', 24000.00, 90.00, TRUE,
 'Interested in databases', JSON_OBJECT('city','Surat','level','Intermediate'), 2);
INSERT INTO enrollments (student_id, course_name, enrolled_on, score, status) VALUES
(1, 'DBMS', '2026-06-01', 88.00, 'Completed'),
(1, 'Python', '2026-06-05', 91.00, 'Completed'),
(2, 'DBMS', '2026-06-01', 94.00, 'Completed'),
(2, 'Web Development', '2026-06-07', 86.00, 'Completed'),
(3, 'DBMS', '2026-06-03', 72.00, 'Completed'),
(4, 'DBMS', '2026-06-01', 97.00, 'Completed'),
(5, 'Python', '2026-06-10', 59.00, 'Enrolled'),
(6, 'DBMS', '2026-06-02', 84.00, 'Completed'),
(7, 'Web Development', '2026-06-11', 78.00, 'Enrolled'),
(8, 'DBMS', '2026-06-04', 89.00, 'Completed');
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM enrollments;
SELECT * FROM students;
SELECT first_name, last_name, email FROM students;
SELECT first_name AS FirstName, fees AS CourseFees FROM students;
SELECT first_name, last_name, fees, fees * 1.18 AS fees_with_tax
FROM students;
SELECT DISTINCT department_id FROM students;
SELECT * FROM students WHERE department_id = 1;
SELECT * FROM students WHERE department_id <> 1;
SELECT * FROM students WHERE age > 20;
SELECT * FROM students WHERE fees <= 22000;
SELECT * FROM students
WHERE age >= 20 AND fees < 28000;
SELECT * FROM students
WHERE department_id = 1 OR department_id = 2;
SELECT * FROM students WHERE NOT is_active;
SELECT * FROM students WHERE fees BETWEEN 18000 AND 25000;
SELECT * FROM students WHERE department_id IN (1, 3);
SELECT * FROM students WHERE department_id NOT IN (1, 3);
SELECT * FROM students WHERE first_name LIKE 'A%';
SELECT * FROM students WHERE first_name LIKE '%a';
SELECT * FROM students WHERE first_name LIKE '%ee%';
SELECT * FROM students WHERE first_name LIKE '_a%';
SELECT * FROM students WHERE phone IS NULL;
SELECT * FROM students WHERE department_id IS NOT NULL;
SELECT * FROM students
WHERE (department_id = 1 OR department_id = 2)
  AND attendance_percent >= 85;
SELECT first_name, fees FROM students ORDER BY fees ASC;
SELECT first_name, attendance_percent
FROM students ORDER BY attendance_percent DESC;
SELECT first_name, department_id, fees
FROM students ORDER BY department_id ASC, fees DESC;
SELECT first_name, fees FROM students ORDER BY fees DESC LIMIT 3;
SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(phone) AS students_with_phone FROM students;
SELECT SUM(fees) AS total_fees FROM students;
SELECT AVG(fees) AS average_fees FROM students;
SELECT MIN(fees) AS lowest_fee, MAX(fees) AS highest_fee FROM students;
SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id;
SELECT department_id, AVG(attendance_percent) AS avg_attendance
FROM students
GROUP BY department_id
HAVING AVG(attendance_percent) >= 80;
SELECT s.student_id, s.first_name, s.last_name, d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;
SELECT s.first_name, d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;
SELECT s.first_name, s.last_name, e.course_name, e.score, e.status
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
ORDER BY s.first_name;
SELECT first_name, fees
FROM students
WHERE fees > (SELECT AVG(fees) FROM students);
SELECT student_id, course_name, score
FROM enrollments
WHERE score > (SELECT AVG(score) FROM enrollments WHERE score IS NOT NULL);
INSERT INTO students
(first_name, last_name, email, age, fees, attendance_percent, department_id)
VALUES ('Niyati', 'Shah', 'niyati.shah@example.com', 20, 21000.00, 80.00, 1);
SELECT * FROM students WHERE email = 'niyati.shah@example.com';
SELECT * FROM students WHERE email = 'niyati.shah@example.com';
UPDATE students
SET fees = 21500.00
WHERE email = 'niyati.shah@example.com';
SELECT * FROM students WHERE email = 'niyati.shah@example.com';
ALTER TABLE students ADD COLUMN city VARCHAR(50);
ALTER TABLE students MODIFY COLUMN city VARCHAR(80);
SELECT UPPER(first_name) AS upper_name, LOWER(last_name) AS lower_name
FROM students;
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM students;
SELECT first_name, LENGTH(first_name) AS name_length FROM students;
SELECT first_name, ROUND(attendance_percent) AS rounded_attendance
FROM students;
SELECT NOW() AS current_datetime, CURDATE() AS today, CURTIME() AS current_time;
SELECT first_name, JSON_EXTRACT(profile, '$.city') AS city_from_json
FROM students;
START TRANSACTION;
UPDATE students SET fees = fees + 100 WHERE student_id = 1;
SELECT student_id, first_name, fees FROM students WHERE student_id = 1;
ROLLBACK;
