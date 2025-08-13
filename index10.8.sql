CREATE TABLE employees (
    emp_no SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    birth_date DATE,
    gender VARCHAR(10),
    hire_date DATE
)

INSERT INTO employees (first_name, last_name, birth_date, gender, hire_date) VALUES
('Ayesha', 'Rahman', '1978-03-15', 'F', '2015-06-01'),
('Tanvir', 'Hossain', '1965-07-22', 'M', '2012-03-10'),
('Nusrat', 'Jahan', '1982-11-05', 'F', '2016-08-15'),
('Farhan', 'Ahmed', '1970-01-30', 'M', '2014-09-20'),
('Mehedi', 'Hasan', '1985-05-12', 'M', '2017-01-25'),
('Shamima', 'Sultana', '1967-09-18', 'F', '2013-04-12'),
('Rafi', 'Khan', '1983-12-07', 'M', '2018-07-30'),
('Maliha', 'Begum', '1975-06-25', 'F', '2015-11-05'),
('Imran', 'Kabir', '1960-02-14', 'M', '2011-12-01'),
('Tania', 'Akter', '1989-08-09', 'F', '2019-03-18'),
('Jubayer', 'Islam', '1974-10-03', 'M', '2014-06-22'),
('Sadia', 'Khatun', '1982-04-27', 'F', '2016-10-10'),
('Rashed', 'Mahmud', '1965-12-19', 'M', '2010-08-01'),
('Mim', 'Chowdhury', '1983-07-16', 'F', '2018-01-12'),
('Arif', 'Uddin', '1967-03-08', 'M', '2012-05-30'),
('Nadia', 'Ferdous', '1981-09-21', 'F', '2017-06-14'),
('Shuvo', 'Roy', '1970-11-11', 'M', '2013-09-25'),
('Lamia', 'Nahar', '1975-01-05', 'F', '2015-02-28'),
('Rakib', 'Hasan', '1960-06-17', 'M', '2011-07-19'),
('Sumaiya', 'Haque', '1989-10-29', 'F', '2019-05-03'),
('Faisal', 'Karim', '1974-02-23', 'M', '2014-01-17'),
('Mariya', 'Islam', '1982-06-11', 'F', '2016-03-22'),
('Shahriar', 'Noman', '1967-08-30', 'M', '2012-11-08'),
('Ruma', 'Parvin', '1983-01-19', 'F', '2018-09-14'),
('Nayeem', 'Rahman', '1975-04-03', 'M', '2015-07-07'),
('Sanjida', 'Akter', '1981-12-25', 'F', '2017-10-20'),
('Hasib', 'Mahmud', '1966-09-13', 'M', '2011-03-05'),
('Mithila', 'Sarker', '1989-05-08', 'F', '2019-01-29'),
('Tariq', 'Aziz', '1970-07-01', 'M', '2013-06-10'),
('Rina', 'Begum', '1982-03-26', 'F', '2016-12-03'),
('Shakil', 'Ahmed', '1965-11-17', 'M', '2010-04-15'),
('Nargis', 'Sultana', '1975-08-13', 'F', '2015-09-09'),
('Zahid', 'Hossain', '1967-01-22', 'M', '2012-02-18'),
('Rehana', 'Khatun', '1983-09-06', 'F', '2018-04-27'),
('Badrul', 'Alam', '1974-05-30', 'M', '2014-11-11'),
('Shaila', 'Ferdous', '1981-07-19', 'F', '2017-08-23'),
('Kamrul', 'Islam', '1966-03-02', 'M', '2011-06-06'),
('Roksana', 'Parvin', '1989-12-15', 'F', '2019-07-01'),
('Sajid', 'Rahman', '1970-09-27', 'M', '2013-02-14'),
('Moushumi', 'Akter', '1975-02-10', 'F', '2015-05-20'),
('Nasir', 'Uddin', '1960-06-04', 'M', '2010-10-30'),
('Shirin', 'Jahan', '1982-07-23', 'F', '2016-01-08'),
('Raihan', 'Kabir', '1967-10-12', 'M', '2012-07-16'),
('Ruma', 'Khatun', '1983-04-01', 'F', '2018-06-05'),
('Asif', 'Iqbal', '1974-08-18', 'M', '2014-03-29'),
('Maliha', 'Sultana', '1981-11-30', 'F', '2017-12-17'),
('Shahadat', 'Hossain', '1965-05-25', 'M', '2011-09-03'),
('Rumana', 'Akter', '1989-01-14', 'F', '2019-10-11'),
('Sanji', 'Akter', '1989-01-14', 'F', '2019-10-11'),
('Tawsif', 'Mahmud', '1970-03-06', 'M', '2013-01-01');

DROP TABLE employees;
SELECT * FROM employees;

EXPLAIN ANALYSE
SELECT * FROM employees WHERE last_name = 'Akter';

create INDEX idx_employee_last_name
    ON employees (last_name);

show data_directory;
