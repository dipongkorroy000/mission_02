-------- module 9.9 ----
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50)
)

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(50),
    department_id INT REFERENCES departments(department_id),
    salary DECIMAL(10,2),
    hire_date DATE
)


--- Inserting sample data 
INSERT INTO departments (department_name) VALUES
('Human Resources'),
('Finance'),
('Engineering'),
('Marketing'),
('Sales'),
('Customer Support'),
('IT'),
('Legal'),
('Operations'),
('Research & Development');

INSERT INTO employees (employee_name, department_id, salary, hire_date) VALUES
('Ayesha Rahman', 1, 55000.00, '2021-03-15'),
('Tanvir Ahmed', 2, 62000.00, '2020-07-01'),
('Nusrat Jahan', 3, 75000.00, '2019-11-20'),
('Rafiul Islam', 4, 48000.00, '2022-01-10'),
('Mehedi Hasan', 5, 51000.00, '2023-05-25'),
('Farzana Akter', 6, 47000.00, '2021-08-30'),
('Shamim Hossain', 7, 68000.00, '2020-02-14'),
('Mithila Chowdhury', 8, 72000.00, '2018-09-05'),
('Jubayer Siddique', 9, 53000.00, '2022-12-01'),
('Tania Sultana', 10, 59000.00, '2023-03-18'),
('Imran Kabir', 1, 56000.00, '2021-06-22'),
('Sadia Islam', 2, 61000.00, '2020-10-10'),
('Rashedul Karim', 3, 77000.00, '2019-04-12'),
('Mahmudul Hasan', 4, 49000.00, '2022-02-28'),
('Sumaiya Haque', 5, 52000.00, '2023-06-15'),
('Nayeem Rahman', 6, 46000.00, '2021-09-19'),
('Shaila Noor', 7, 69000.00, '2020-03-03'),
('Fahim Reza', 8, 73000.00, '2018-10-20'),
('Rumana Kabir', 9, 54000.00, '2022-11-11'),
('Zahidul Islam', 10, 60000.00, '2023-04-05');

----- join departments and employees ----
SELECT * FROM employees
    JOIN departments ON employees.department_id = departments.department_id;
-- alternative
SELECT * FROM employees
    JOIN departments USING(department_id);

SELECT department_name FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name

SELECT department_name, avg(salary) FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name

--- just name change and use round --
SELECT department_name, round(avg(salary)) as avg_salary FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name

SELECT * FROM employees

SELECT * FROM departments

------- module 9.10 ----

SELECT department_name, count(*) as avg_salary FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name

--- alternative 
SELECT department_name, count(*) as avg_salary FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name

----- maximum avg_salary 
SELECT department_name, round(avg(salary)) as avg_salary FROM employees
    JOIN departments USING(department_id)
        GROUP BY department_name
            ORDER BY avg_salary
                DESC LIMIT 1

----- total years join employees
SELECT extract(YEAR FROM hire_date) FROM employees
    GROUP BY extract(YEAR FROM hire_date)

---- alternative 
SELECT extract(YEAR FROM hire_date) as hire_year FROM employees GROUP BY hire_year

----- hire year join employees 
SELECT extract(YEAR FROM hire_date) as hire_year , count(*)FROM employees GROUP BY hire_year

DROP TABLE departments;
 
DROP TABLE employees;


-------- module 10.1 -----

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2)
)

INSERT INTO orders (customer_id, order_date, total_amount) VALUES (1, '2022-01-05', 100.50), (2, '2020-01-07', 200.75), (1, '2022-01-08', 150.25), (3, '2020-05-10', 300.00), (2, '2020-01-15', 180.50), (3, '2020-01-20', 220.25), (1, '2020-01-25', 90.00), (2, '2020-01-28', 120.75), (3, '2020-02-01', 250.50), (4, '2023-02-05', 190.25)

SELECT * FROM orders;
DROP TABLE orders;

----- total customer
SELECT customer_id FROM orders GROUP BY customer_id;

----- total order each customer
SELECT customer_id, count(order_id) FROM orders GROUP BY customer_id;

---- whose order > 2
SELECT customer_id, count(order_id) FROM orders GROUP BY customer_id HAVING count(order_id) > 2;

---- whose order > 2 , total order and total amount
SELECT customer_id, count(order_id), sum(total_amount) FROM orders GROUP BY customer_id HAVING count(order_id) > 2;

SELECT extract(MONTH FROM order_date) as month, sum(total_amount) FROM orders GROUP BY month;

