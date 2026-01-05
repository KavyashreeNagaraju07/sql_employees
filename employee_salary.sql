SELECT VERSION();
USE sql_practice;
SELECT DATABASE();
CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  role VARCHAR(50),
  department VARCHAR(50),
  salary INT
);
INSERT INTO employees (emp_id, name, role, department, salary) VALUES
(1, 'Rahul', 'Data Analyst', 'Analytics', 70000),
(2, 'Anita', 'ML Engineer', 'AI', 90000),
(3, 'John', 'Backend Dev', 'Engineering', 80000),
(4, 'Sara', 'Data Scientist', 'AI', 95000);
# View all emplopyees
SELECT * FROM employees;
# Show only names and salary
SELECT name, salary FROM employees;
# Employees from AI Department
SELECT *
FROM employees
WHERE department = 'AI';
# Employees earning more than 80,000
SELECT *
FROM employees
WHERE salary > 80000;
# Sort employees by salary 
SELECT *
FROM employees
ORDER BY salary  DESC
LIMIT 1;
# Top 2 highest paid salary
SELECT *
FROM employees
ORDER BY salary  DESC
LIMIT 2;
# Intermediate
# Count employees in each department
SELECT department, COUNT(*) AS emp_count
FROM employees
GROUP BY department;
# Avgerage salary per department
SELECT department, AVG(salary) AS AVG_SALARY
FROM employees
GROUP BY department;
# Departments with average salary > 80,000
SELECT department, AVG(salary) AS AVG_SALARY
FROM employees
GROUP BY department
HAVING AVG_SALARY > 80000;
# Highest salary in each department
SELECT department, MAX(salary) AS max_salary
FROM employees
GROUP BY department;
# Employees whose name starts with 'A'
SELECT *
FROM employees
WHERE name LIKE 'A%';
# Second highest salary (classic interview question)
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);
# for third highest
SELECT MAX(salary) 
FROM employees
WHERE salary < (
  SELECT MAX(salary) 
  FROM employees
  WHERE salary < (
    SELECT MAX(salary) FROM employees
  )
);
# highest paid employee in each department
SELECT *
FROM employees e
WHERE salary = (
  SELECT MAX(salary)
  FROM employees
  WHERE department = e.department
);
# Employees earning above department average
SELECT *
FROM employees e
WHERE salary > (
  SELECT AVG(salary)
  FROM employees
  WHERE department = e.department
);
# Salary bands with CASE WHEN
SELECT name, salary,
CASE
  WHEN salary >= 90000 THEN 'High'
  WHEN salary >= 75000 THEN 'Medium'
  ELSE 'Low'
END AS salary_band
FROM employees;

