------ module 9.1 -----

--- my time zone 
SHOW timezone

--- date, time , zone --> ts
SELECT now();

CREATE TABLE timeZ (ts TIMESTAMP without time zone, tsz TIMESTAMP with time zone);

INSERT INTO timeZ VALUES('2025-01-12 5:24:00', '2025-01-12 5:24:00' )

SELECT * FROM timeZ

SELECT CURRENT_DATE;
---alternative-
SELECT now()::DATE

SELECT now()::TIME

--- date formate customize 
SELECT to_char(now(), 'yyyy/mm/dd')

SELECT to_char(now(), 'DDD')

SELECT CURRENT_DATE - INTERVAL '1 year 2 month'

SELECT age(CURRENT_DATE, '2002-09-15')

SELECT * FROM students

-- each student age 
SELECT *, age(CURRENT_DATE, dob) FROM students;

SELECT extract( YEAR FROM '2025-01-25'::DATE)

SELECT extract( MONTH FROM '2025-01-25'::DATE)

SELECT extract( DAY FROM '2025-01-25'::DATE)

SELECT 0::BOOLEAN;
SELECT 1::BOOLEAN;

SELECT 'y'::BOOLEAN;
SELECT 'n'::BOOLEAN;

DROP TABLE students;
DROP TABLE timeZ;