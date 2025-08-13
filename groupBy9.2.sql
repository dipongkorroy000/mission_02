------ module 9.2 ---

--- Group by --
SELECT * FROM students

-- different countries students
SELECT country, count(*) FROM students GROUP BY country 

-- different countries students and average age
SELECT country, count(*), avg(age) FROM students GROUP BY country 

-- -- different countries students and average age up to 20.6
SELECT country, avg(age) FROM students
    GROUP BY country 
        HAVING avg(age) > 20.6


-- count students born in each year
SELECT extract(YEAR FROM dob) as birth_year, count(*)
    FROM students
        GROUP BY birth_year