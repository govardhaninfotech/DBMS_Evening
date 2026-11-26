from pathlib import Path

sql = r"""/*
=============================================================
DBMS PRACTICAL WORKBOOK — MYSQL WORKBENCH
Topic: Tables, Data Types, Constraints, SELECT, WHERE & SQL
Recommended: MySQL 8.0+
How to run:
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open this file (File > Open SQL Script).
3. Run the script in sections using the lightning-bolt button,
   or select a section and click Execute.
4. Read each comment, run the query, and observe the output.

NOTE:
- This practical creates/uses a database named dbms_practical.
- It drops and recreates the three practice tables each time it runs.
- Do not use DROP statements on a database containing important data.
=============================================================
*/

-- =========================================================
-- PRACTICAL 1: CREATE AND SELECT A DATABASE
-- =========================================================
CREATE DATABASE IF NOT EXISTS dbms_practical;
USE dbms_practical;

-- Rebuild the practice tables so the file can be run again.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- =========================================================
-- PRACTICAL 2: MYSQL DATA TYPES — EXAMPLES
-- =========================================================
/*
Common data type families:

Numbers:
  TINYINT, SMALLINT, MEDIUMINT, INT/INTEGER, BIGINT
  DECIMAL(p,s) — exact values, useful for fees and money
  FLOAT, DOUBLE — approximate decimal values
  BIT(n), BOOLEAN/BOOL (BOOLEAN is treated as TINYINT(1))

Text:
  CHAR(n) — fixed-length text
  VARCHAR(n) — variable-length text
  TINYTEXT, TEXT, MEDIUMTEXT, LONGTEXT — longer text
  BINARY, VARBINARY, BLOB, MEDIUMBLOB, LONGBLOB — binary data

Date and time:
  DATE, TIME, DATETIME, TIMESTAMP, YEAR

Other:
  ENUM — one value from a predefined list
  SET — zero or more values from a predefined list
  JSON — JSON documents (MySQL 5.7.8+)

Choose a type based on the values you need to store. Avoid FLOAT/DOUBLE
for exact money values; use DECIMAL instead.
*/

-- =========================================================
-- PRACTICAL 3: CREATE TABLES WITH DATA TYPES & CONSTRAINTS
-- =========================================================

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

-- View table structure.
DESCRIBE departments;
DESCRIBE students;
DESCRIBE enrollments;
SHOW TABLES;

-- =========================================================
-- PRACTICAL 4: INSERT SAMPLE DATA
-- =========================================================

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

-- Check inserted data.
SELECT * FROM departments;
SELECT * FROM students;
SELECT * FROM enrollments;

-- =========================================================
-- PRACTICAL 5: SELECT — RETRIEVE DATA
-- =========================================================

-- 1. Retrieve every column and every row.
SELECT * FROM students;

-- 2. Retrieve selected columns only.
SELECT first_name, last_name, email FROM students;

-- 3. Use an alias to give a column a display name.
SELECT first_name AS FirstName, fees AS CourseFees FROM students;

-- 4. Display a calculated column.
SELECT first_name, last_name, fees, fees * 1.18 AS fees_with_tax
FROM students;

-- 5. Remove duplicate values.
SELECT DISTINCT department_id FROM students;

-- =========================================================
-- PRACTICAL 6: WHERE — FILTER ROWS
-- =========================================================

-- 1. Equality.
SELECT * FROM students WHERE department_id = 1;

-- 2. Not equal to (both <> and != are supported by MySQL).
SELECT * FROM students WHERE department_id <> 1;

-- 3. Greater than, less than, greater than/equal, less than/equal.
SELECT * FROM students WHERE age > 20;
SELECT * FROM students WHERE fees <= 22000;

-- 4. AND: both conditions must be true.
SELECT * FROM students
WHERE age >= 20 AND fees < 28000;

-- 5. OR: at least one condition must be true.
SELECT * FROM students
WHERE department_id = 1 OR department_id = 2;

-- 6. NOT: reverse a condition.
SELECT * FROM students WHERE NOT is_active;

-- 7. BETWEEN: inclusive range.
SELECT * FROM students WHERE fees BETWEEN 18000 AND 25000;

-- 8. IN: match any value in a list.
SELECT * FROM students WHERE department_id IN (1, 3);

-- 9. NOT IN.
SELECT * FROM students WHERE department_id NOT IN (1, 3);

-- 10. LIKE: pattern matching.
-- Starts with 'A'
SELECT * FROM students WHERE first_name LIKE 'A%';
-- Ends with 'a'
SELECT * FROM students WHERE first_name LIKE '%a';
-- Contains 'ee'
SELECT * FROM students WHERE first_name LIKE '%ee%';
-- One-character wildcard: names with second character 'a'
SELECT * FROM students WHERE first_name LIKE '_a%';

-- 11. IS NULL / IS NOT NULL.
SELECT * FROM students WHERE phone IS NULL;
SELECT * FROM students WHERE department_id IS NOT NULL;

-- 12. Combine conditions. Use parentheses to make logic clear.
SELECT * FROM students
WHERE (department_id = 1 OR department_id = 2)
  AND attendance_percent >= 85;

-- =========================================================
-- PRACTICAL 7: SORTING AND LIMITING
-- =========================================================

-- Ascending order (ASC is the default).
SELECT first_name, fees FROM students ORDER BY fees ASC;

-- Descending order.
SELECT first_name, attendance_percent
FROM students ORDER BY attendance_percent DESC;

-- Sort by more than one column.
SELECT first_name, department_id, fees
FROM students ORDER BY department_id ASC, fees DESC;

-- Show only the first 3 rows after sorting.
SELECT first_name, fees FROM students ORDER BY fees DESC LIMIT 3;

-- =========================================================
-- PRACTICAL 8: AGGREGATE FUNCTIONS
-- =========================================================

SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(phone) AS students_with_phone FROM students;
SELECT SUM(fees) AS total_fees FROM students;
SELECT AVG(fees) AS average_fees FROM students;
SELECT MIN(fees) AS lowest_fee, MAX(fees) AS highest_fee FROM students;

-- GROUP BY: one result per department.
SELECT department_id, COUNT(*) AS student_count
FROM students
GROUP BY department_id;

-- HAVING: filter grouped results (WHERE filters rows before grouping).
SELECT department_id, AVG(attendance_percent) AS avg_attendance
FROM students
GROUP BY department_id
HAVING AVG(attendance_percent) >= 80;

-- =========================================================
-- PRACTICAL 9: JOINS
-- =========================================================

-- INNER JOIN: only matching student/department records.
SELECT s.student_id, s.first_name, s.last_name, d.department_name
FROM students AS s
INNER JOIN departments AS d
    ON s.department_id = d.department_id;

-- LEFT JOIN: all students, including students without a matching department.
SELECT s.first_name, d.department_name
FROM students AS s
LEFT JOIN departments AS d
    ON s.department_id = d.department_id;

-- Join students to their course enrollments.
SELECT s.first_name, s.last_name, e.course_name, e.score, e.status
FROM students AS s
INNER JOIN enrollments AS e
    ON s.student_id = e.student_id
ORDER BY s.first_name;

-- =========================================================
-- PRACTICAL 10: SUBQUERIES
-- =========================================================

-- Students whose fees are above the average fees.
SELECT first_name, fees
FROM students
WHERE fees > (SELECT AVG(fees) FROM students);

-- Students with a score above the average score across enrollments.
SELECT student_id, course_name, score
FROM enrollments
WHERE score > (SELECT AVG(score) FROM enrollments WHERE score IS NOT NULL);

-- =========================================================
-- PRACTICAL 11: INSERT, UPDATE AND DELETE
-- =========================================================

-- INSERT one new student. Run once; the email must be unique.
INSERT INTO students
(first_name, last_name, email, age, fees, attendance_percent, department_id)
VALUES ('Niyati', 'Shah', 'niyati.shah@example.com', 20, 21000.00, 80.00, 1);

-- Verify the inserted row.
SELECT * FROM students WHERE email = 'niyati.shah@example.com';

-- UPDATE: always test the WHERE condition with SELECT first.
SELECT * FROM students WHERE email = 'niyati.shah@example.com';
UPDATE students
SET fees = 21500.00
WHERE email = 'niyati.shah@example.com';

-- DELETE: always check which row will be deleted first.
SELECT * FROM students WHERE email = 'niyati.shah@example.com';
-- Uncomment this line only when you want to practise DELETE:
-- DELETE FROM students WHERE email = 'niyati.shah@example.com';

-- IMPORTANT: UPDATE or DELETE without WHERE may affect every row.

-- =========================================================
-- PRACTICAL 12: ALTER TABLE
-- =========================================================

-- Add a column.
ALTER TABLE students ADD COLUMN city VARCHAR(50);

-- Change a column's type/size (example).
ALTER TABLE students MODIFY COLUMN city VARCHAR(80);

-- Rename a column (MySQL 8.0).
-- Uncomment to practise:
-- ALTER TABLE students RENAME COLUMN city TO home_city;

-- Remove the added column (uncomment only after practising with it).
-- ALTER TABLE students DROP COLUMN city;

-- =========================================================
-- PRACTICAL 13: CONSTRAINT DEMONSTRATIONS
-- =========================================================
/*
PRIMARY KEY: uniquely identifies each row; cannot be NULL.
FOREIGN KEY: requires a referenced parent row (or NULL if allowed).
NOT NULL: value is required.
UNIQUE: prevents duplicate values.
DEFAULT: supplies a value when omitted.
CHECK: validates a condition (enforced in modern MySQL 8.0).
AUTO_INCREMENT: generates numeric IDs automatically.
ENUM: restricts a column to one of the listed values.
*/

-- These statements intentionally violate constraints. Run ONE at a time
-- to observe the error; do not run them with the whole script:
-- Duplicate email violates UNIQUE:
-- INSERT INTO students (first_name,last_name,email,fees)
-- VALUES ('Test','Student','aarav.shah@example.com',1000);
--
-- Negative fees violates CHECK:
-- INSERT INTO students (first_name,last_name,email,fees)
-- VALUES ('Test','Student','test.negative@example.com',-500);
--
-- Invalid department_id violates FOREIGN KEY:
-- INSERT INTO students (first_name,last_name,email,fees,department_id)
-- VALUES ('Test','Student','test.fk@example.com',1000,9999);

-- =========================================================
-- PRACTICAL 14: USEFUL FUNCTIONS
-- =========================================================

SELECT UPPER(first_name) AS upper_name, LOWER(last_name) AS lower_name
FROM students;

SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM students;

SELECT first_name, LENGTH(first_name) AS name_length FROM students;

SELECT first_name, ROUND(attendance_percent) AS rounded_attendance
FROM students;

SELECT NOW() AS current_datetime, CURDATE() AS today, CURTIME() AS current_time;

-- JSON example.
SELECT first_name, JSON_EXTRACT(profile, '$.city') AS city_from_json
FROM students;

-- =========================================================
-- PRACTICAL 15: TRANSACTIONS (BASIC INTRODUCTION)
-- =========================================================
/*
Use transactions for a group of changes that should succeed together.
The following example changes a sample student's fee and then rolls it back.
Run the three statements together in order.
*/
START TRANSACTION;
UPDATE students SET fees = fees + 100 WHERE student_id = 1;
SELECT student_id, first_name, fees FROM students WHERE student_id = 1;
ROLLBACK;
-- After ROLLBACK, the fee returns to its earlier value.

-- =========================================================
-- STUDENT PRACTICE QUESTIONS
-- Try to write these queries without looking at the examples above.
-- =========================================================
/*
1. Display only first_name, email and fees for all students.
2. Find students whose age is greater than 19.
3. Find students whose fees are between 20000 and 28000.
4. Find students in department 1 AND with attendance above 85.
5. Find students in department 1 OR department 3.
6. Find students whose first name starts with 'M'.
7. Display students ordered by attendance from highest to lowest.
8. Display the 5 students with the lowest fees.
9. Count the total number of active students.
10. Find the average fee in each department.
11. Show departments whose average attendance is above 80.
12. Display each student's name and department name using a JOIN.
13. Display each student's name, course name and score.
14. Find students whose fees are higher than the overall average.
15. Insert one new student using your own sample values.
16. Update that student's attendance using their email in WHERE.
17. Explain the difference between WHERE and HAVING.
18. Explain the difference between INNER JOIN and LEFT JOIN.
19. Identify the PRIMARY KEY and FOREIGN KEY in each table.
20. Try inserting a duplicate email and explain the error.
*/

-- End of practical workbook.
"""

path = Path("/mnt/data/DBMS_MySQL_Workbench_Practical.sql")
path.write_text(sql, encoding="utf-8")
print(f"Created: {path}\nSize: {path.stat().st_size:,} bytes")
