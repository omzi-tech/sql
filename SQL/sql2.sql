USE tutorial_db;
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    grade DECIMAL(5,2)
);

-- Insert Sample Data
INSERT INTO students (first_name, last_name, birth_date, grade) VALUES
('John', 'Doe', '2000-01-15', 85.5),
('Jane', 'Smith', '1999-07-22', 92.3),
('Jim', 'Brown', '2001-03-03', 76.8),
('Jake', 'White', '1998-11-30', 88.1);

-- Basic Operators
-- 1. Select all students
SELECT * FROM students;

-- 2. Select students with grade greater than 80
SELECT * FROM students WHERE grade > 80;

-- 3. Select students born after the year 2000
SELECT * FROM students WHERE birth_date > '2000-01-01';

-- 4. Select students with last name 'Smith'
SELECT * FROM students WHERE last_name = 'Smith';

-- String Functions
-- 5. Concatenate first and last names
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM students;

-- 6. Convert first names to uppercase
SELECT UPPER(first_name) FROM students;

-- 7. Convert last names to lowercase
SELECT LOWER(last_name) FROM students;

-- 8. Get the length of first names
SELECT LENGTH(first_name) FROM students;

-- Numeric Functions
-- 9. Round the grades to the nearest whole number
SELECT ROUND(grade) FROM students;

-- 10. Get the floor value of grades
SELECT FLOOR(grade) FROM students;

-- 11. Get the ceiling value of grades
SELECT CEIL(grade) FROM students;

-- 12. Get the absolute value of grades
SELECT ABS(grade) FROM students;

-- Date Functions
-- 13. Get the current date and time
SELECT NOW();

-- 14. Get the current date
SELECT CURDATE();

-- 15. Add 10 days to birth dates
SELECT DATE_ADD(birth_date, INTERVAL 10 DAY) FROM students;

-- 16. Calculate the number of days between today and birth dates
SELECT DATEDIFF(NOW(), birth_date) FROM students;

-- Advanced Queries
-- 17. Select students with grades between 80 and 90
SELECT * FROM students WHERE grade BETWEEN 80 AND 90;

-- 18. Select students whose first name starts with 'J'
SELECT * FROM students WHERE first_name LIKE 'J%';

-- 19. Select students and sort by last name
SELECT * FROM students ORDER BY last_name;

-- 20. Select the average grade of all students
SELECT AVG(grade) AS average_grade FROM students;