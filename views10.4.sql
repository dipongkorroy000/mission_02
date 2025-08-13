---------- module 10.4 -------
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    department_name VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE
)

INSERT INTO employees (employee_name, department_name, salary, hire_date) VALUES
('Ayesha Rahman', 'HR', 28000.00, '2022-01-15'),
('Farzana Akter', 'Marketing', 12000.00, '2023-02-20'),
('Nusrat Jahan', 'Marketing', 15000.00, '2022-04-12'),
('Tanvir Islam', 'HR', 20000.00, '2022-03-10'),
('Sabbir Ahmed', 'Marketing', 12000.00, '2022-07-08'),
('Imran Hossain', 'Research', 18000.00, '2023-05-18'),
('Jubayer Alam', 'Research', 11000.00, '2022-06-30'),
('Mehzabin Chowdhury', 'Quality Assurance', 26000.00, '2023-01-25'),
('Rumana Kabir', 'Quality Assurance', 11000.00, '2022-09-03'),
('Shamima Nasrin', 'Admin', 12000.00, '2022-05-22'),
('Shamima Nasrin', 'Business', 15000.00, '2022-05-22'),
('Shamima Nasrin', 'Business', 20000.00, '2022-01-22'),
('Shamima Nasrin', 'Business', 12000.00, '2022-04-22'),
('Shamima Nasrin', 'Management', 18000.00, '2022-02-22'),
('Shamima Nasrin', 'Management', 11000.00, '2022-03-22'),
('Shamima Nasrin', 'Management', 26000.00, '2022-01-22'),
('Shamima Nasrin', 'Finance', 11000.00, '2022-02-22'),
('Mahfuz Rony', 'Finance', 12000.00, '2023-03-12'),
('Tanjina Sultana', 'Finance', 15000.00, '2023-08-09'),
('Kamrul Ahsan', 'Finance', 20000.00, '2022-05-17'),
('Shuvo Roy', 'IT', 12000.00, '2023-04-14'),
('Fahim Reza', 'IT', 18000.00, '2022-03-28'),
('Maliha Tasnim', 'Sales', 11000.00, '2022-08-11'),
('Rashedul Karim', 'Sales', 26000.00, '2023-02-07'),
('Arif Chowdhury', 'Sales', 11000.00, '2022-01-20'),
('Sadia Mahmud', 'Sales', 12000.00, '2023-06-30'),
('Tania Rahman', 'Legal', 15000.00, '2022-10-05'),
('Lubna Akter', 'Operations', 20000.00, '2023-09-15'),
('Rezaul Karim', 'Operations', 12000.00, '2022-04-25'),
('Mim Zaman', 'Operations', 18000.00, '2022-11-19');

SELECT department_name, avg(salary) FROM employees GROUP BY department_name

----- alternative ,,, like function = VIEW
CREATE VIEW dept_avg_salary
    AS SELECT department_name, avg(salary) FROM employees GROUP BY department_name;

SELECT * FROM dept_avg_salary;
DROP View dept_avg_salary;

create VIEW test_view1
    AS SELECT employee_name, salary, department_name FROM employees
        WHERE department_name in (SELECT department_name FROM employees WHERE department_name LIKE '%R%')

SELECT * FROM test_view1;
DROP View test_view1;

-- Simplifying complex queries
-- Improved Security
-- Enhanced data abstraction






DROP TABLE employees;



