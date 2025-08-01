CREATE DATABASE employee_directory_db;

USE employee_directory_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    email VARCHAR(100),
    hire_date DATE,
    manager_id INT
);

INSERT INTO employees (emp_id, name, department, salary, email, hire_date, manager_id) VALUES
(1, 'Rajesh Kumar', 'Sales', 55000, 'rajesh@example.com', '2020-03-15', 5),
(2, 'Anita Roy', 'Marketing', 60000, 'anita@example.com', '2019-06-20', NULL),
(3, 'Rohan Das', 'IT', 72000, 'rohan@example.com', '2021-01-10', 6),
(4, 'Meena Khan', 'HR', 48000, 'meena@example.com', '2018-09-01', 2),
(5, 'Arun Raman', 'Sales', 51000, 'arun@example.com', '2022-05-12', NULL),
(6, 'Priya Menon', 'IT', 82000, 'priya@example.com', '2020-08-22', NULL),
(7, 'Suresh Balan', 'Marketing', 45000, 'suresh@example.com', '2017-11-30', 2),
(8, 'Divya Raman', 'Sales', 39000, 'divya@example.com', '2023-01-18', 1),
(9, 'Karan', 'Support', 43000, 'karan@example.com', '2022-02-05', 3),
(10, 'Nithyan', 'Marketing', 77000, 'nithyan@example.com', '2019-04-17', 2);


-- a) Employees with salary > 50,000 in Sales or Marketing (name, salary, dept)
SELECT name, salary, department
FROM employees
WHERE salary > 50000 AND department IN ('Sales', 'Marketing');

-- b) List all unique departments
SELECT DISTINCT department
FROM employees;

-- c) Employees whose name ends with 'an'
SELECT * 
FROM employees
WHERE name LIKE '%an';

-- d) Employees with no manager
SELECT * 
FROM employees
WHERE manager_id IS NULL;

-- e) Employees with salary between 40,000 and 80,000
SELECT * 
FROM employees
WHERE salary BETWEEN 40000 AND 80000;

-- f) Sort by department ASC, salary DESC
SELECT * 
FROM employees
ORDER BY department ASC, salary DESC;
