CREATE TABLE em(
emp_id INT,
emp_name VARCHAR(50),
department VARCHAR(50),
salary INT
);

SELECT * FROM em;

INSERT INTO em VALUES
(1, 'Sajin', 'Data', 50000),
(2, 'Arun', 'Data', 60000),
(3, 'Kumar', 'Data', 55000),
(4, 'Priya', 'HR', 40000),
(5, 'Divya', 'HR', 45000),
(6, 'John', 'Sales', 70000),
(7, 'Raj', 'Sales', 65000);

SELECT * FROM em;

--finding average salary of all employees
SELECT emp_name,salary,AVG(salary) OVER() AS avg_salary
FROM em;

SELECT emp_name,salary,department,AVG(salary) OVER(PARTITION BY department) AS dept_avg_salary
FROM em;

SELECT emp_name,salary,AVG(salary) OVER() AS avg_salary,AVG(salary) OVER(PARTITION BY department) AS dept_avg_salary
FROM em;