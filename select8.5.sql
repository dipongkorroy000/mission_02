------- module 8.5 ------
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT,
    grade CHAR(2),
    course VARCHAR(50),
    email VARCHAR(100),
    dob DATE,
    blood_group VARCHAR(5),
    country VARCHAR(50)
);

INSERT INTO students (
    first_name, last_name, age, grade, course, email, dob, blood_group, country
) VALUES
('John', 'Doe', 20, 'A', 'Math', 'john.doe@gmail.com', '2004-01-15', 'O+', 'USA'),
('Aisha', 'Rahman', 19, 'B', 'Biology', NULL, '2005-03-22', 'A+', 'Vietnam'),
('Carlos', 'Mendez', 23, 'A', 'Physics', 'carlos.mendez@uni.mx', '2003-07-09', 'B+', 'Mexico'),
('Emily', 'Smith', 18, 'C', 'History', 'emily.smith@school.uk', '2006-11-30', 'AB-', 'UK'),
('Tariq', 'Khan', 22, 'B', 'Computer Science', 'tariq.khan@tech.pk', '2002-05-17', 'O-', 'Canada'),
('Yuki', 'Tanaka', 20, 'A', 'Chemistry', 'yuki.tanaka@uni.jp', '2004-02-28', 'A-', 'Denmark'),
('Fatima', 'Zahra', 25, 'B', 'English', 'fatima.zahra@edu.ma', '2005-08-12', 'B-', 'Morocco'),
('Liam', 'Johnson', 21, 'A', 'Economics', 'liam.johnson@college.ca', '2003-09-03', 'AB+', 'Canada'),
('Chen', 'Wei', 26, 'C', 'Art', 'chen.wei@academy.cn', '2004-06-25', 'O+', 'Morocco'),
('Sophia', 'Martinez', 25, 'B', 'Music', 'sophia.martinez@school.es', '2006-12-19', 'A+', 'South Africa'),
('Rohan', 'Sen', 20, 'A', 'Engineering', 'rohan.sen@tech.in', '2004-04-10', 'B+', 'Morocco'),
('Nora', 'Andersen', 23, 'B', 'Literature', 'nora.andersen@uni.dk', '2005-10-05', 'O-', 'Denmark'),
('Ahmed', 'El-Sayed', 21, 'A', 'Architecture', 'ahmed.elsayed@edu.eg', '2003-01-20', 'A+', 'Egypt'),
('Isabella', 'Rossi', 24, 'C', 'Philosophy', 'isabella.rossi@school.it', '2006-07-14', 'AB+', 'Denmark'),
('David', 'Nguyen', 22, 'B', 'Business', 'david.nguyen@college.vn', '2002-09-29', 'O+', 'Vietnam'),
('Maya', 'Petrova', 20, 'A', 'Design', 'maya.petrova@uni.ru', '2004-05-06', 'B-', 'South Africa'),
('Jaman', 'Ali', 19, 'B', 'Political Science', NULL, '2005-12-03', 'A-', 'Canada'),
('Chloe', 'Dubois', 21, 'C', 'Psychology', 'chloe.dubois@school.fr', '2003-03-18', 'AB-', 'UK'),
('Thaboan', 'Mokoena', 24, 'A', 'Statistics', 'thabo.mokoena@uni.za', '2004-08-21', 'O-', 'South Africa'),
('Hyejin', 'Park', 18, 'B', 'Sociology', 'hyejin.park@edu.kr', '2006-02-11', 'B+', 'USA');


SELECT * FROM students

SELECT email FROM students

SELECT email, age FROM students

SELECT email as studentEmail FROM students

SELECT email as "Student Email" FROM students

SELECT * FROM students ORDER BY first_name ASC

SELECT * FROM students ORDER BY age DESC

SELECT * FROM students ORDER BY dob DESC

SELECT country FROM students ORDER BY country DESC

-- unique data 
SELECT DISTINCT blood_group FROM students 

--- delete the students full table
DROP TABLE students;

-- filter data
SELECT * FROM students WHERE country = 'USA'

SELECT * FROM students WHERE grade = 'A' AND course = 'Physics'

SELECT * FROM students WHERE blood_group = 'A+'

SELECT * FROM students WHERE country = 'USA' OR country = 'Canada'

SELECT * FROM students WHERE (country = 'USA' OR country = 'Canada') AND age = 20

SELECT * FROM students WHERE age > 23 AND course = 'Music';

SELECT * FROM students WHERE age != 20

-- alternative
SELECT * FROM students WHERE NOT age = 20

-- alternative 
SELECT * FROM students WHERE age <> 20 


-------- module 8.6 -------
SELECT upper(first_name) FROM students 

SELECT upper(first_name) as first_name_in_upper_case, * FROM students

SELECT concat(first_name, ' ', last_name) FROM students

SELECT length(first_name) FROM students

SELECT avg(age) FROM students

SELECT max(age) FROM students

SELECT count(*) FROM students


------ Aggregate functions -----
 --- input many row or many data -> output many data

 -- upper(), lower(), concat(), length, 

------ Scalar functions ------
    ---- input many row or many data -> output single data

 -- avg(), max(), min(), sum(), count(), 


SELECT max(length(first_name)) FROM students

------ module 8.7 -----

SELECT * FROM students WHERE country = 'USA'

-- alternative 
SELECT * FROM students WHERE NOT country != 'USA'

SELECT * FROM students WHERE email is NULL

SELECT * FROM students WHERE email is NOT NULL

SELECT * FROM students 

-- if email = null --> output 'email not found'
SELECT COALESCE(email, 'email not provided') FROM students

-- if email = null --> output 'email not found'
SELECT COALESCE(email, 'email not provided') as "Email", first_name, blood_group FROM students

-- SELECT * FROM students WHERE country = 'USA' or country = 'UK' or country = "Canada"
-- alternative
SELECT * FROM students WHERE country IN('USA', 'UK', 'Canada');
-- opposite
SELECT * FROM students WHERE country NOT IN('USA', 'UK', 'Canada');

SELECT * FROM students WHERE dob BETWEEN '2002-01-01' and '2004-01-01'

----- LIKE is case sensitive ----

-- last an letter first_name find
SELECT * FROM students WHERE first_name LIKE '%an'

-- first S letter first_name find
SELECT * FROM students WHERE first_name LIKE 'S%'

-- first (__) = first 2 letter , after letter a find
SELECT * FROM students WHERE first_name LIKE '__a%'

-- first (__) = first 2 letter , after letter a before 2 latter, 
SELECT * FROM students WHERE first_name LIKE '__a%__'

SELECT * FROM students WHERE first_name LIKE '%A'

------ ILIKE is case insensitive ----
SELECT * FROM students WHERE first_name ILIKE '%a'


------ module 8.9 ----

SELECT * FROM students WHERE country IN('USA', 'UK', 'Canada')

SELECT * FROM students WHERE country IN('USA', 'UK', 'Canada') LIMIT 3

--- OFFSET 2 = skip 2 then data
SELECT * FROM students WHERE country IN('USA', 'UK', 'Canada') LIMIT 3 OFFSET 2

 ----- Pagination functions ----
SELECT * FROM students LIMIT 5 OFFSET 5 * 0

SELECT * FROM students LIMIT 5 OFFSET 5 * 1

SELECT * FROM students LIMIT 5 OFFSET 5 * 2


SELECT * FROM students

-- all grade = "C" rows delete
DELETE FROM students WHERE grade = 'C'

-- all grade = "C" and if country = "UK" rows delete
DELETE FROM students WHERE grade = 'C' AND country = 'UK'


------- module 8.10 -----

-- update student email by student_id
UPDATE students SET email = 'default@email.com' WHERE student_id = 15

-- update student email and age by student_id
UPDATE students SET email = 'default@email.com', age = 23 WHERE student_id = 15



