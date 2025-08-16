USE database_name;
CREATE TABLE employees (
    id INT PRIMARY KEY,                -- Unique ID for each employee
    first_name VARCHAR(50) NOT NULL,   -- String up to 50 characters
    last_name VARCHAR(50) NOT NULL,
    department VARCHAR(50),
    salary DECIMAL(10,2),               -- Up to 10 digits, 2 decimal places
    hire_date DATE
);

DESC employees;

CREATE DATABASE database_name;

INSERT INTO employees (id, first_name, last_name, department, salary, hire_date)
VALUES
(1, 'Alice', 'Johnson', 'HR', 50000.00, '2020-01-15'),
(2, 'Bob', 'Smith', 'IT', 65000.00, '2018-07-01'),
(3, 'Carol', 'Lee', 'Finance', 70000.00, '2019-03-23'),
(4, 'David', 'Kim', 'IT', 72000.00, '2021-11-05'),
(5, 'Eva', 'Brown', 'HR', 48000.00, '2022-05-12');

select * from employees order by salary desc limit 4;
select * from employees where department = "HR" order by salary asc;

select * from employees where department = "IT" order by salary desc limit 3;
select first_name,last_name from employees where year(hire_date) > 2020 order by hire_date asc;
select * from employees where last_name like "%n";
select avg(salary) as avg_salary from employees;
desc employees;

select department , count(*) as emp_count from employees group by department having count(*)>1;
select department,  sum(salary) as salary from employees where department = "IT";
select department, avg(salary) as salary from employees where year(hire_date) > 2020 group by department;

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    budget DECIMAL(12,2) NOT NULL
);

INSERT INTO projects (project_id, project_name, department, budget)
VALUES
(1, 'HR Portal', 'HR', 20000),
(2, 'Cloud Migrate', 'IT', 50000),
(3, 'Audit System', 'Finance', 30000),
(4, 'AI Project', 'IT', 80000);

desc projects;
SELECT e.first_name, e.department, p.project_name
FROM employees e
INNER JOIN projects p
ON e.department = p.department;


SELECT p.project_name
FROM projects AS p
LEFT JOIN employees AS e
ON p.department = e.department;

SELECT e.first_name, e.salary, e.department
FROM employees e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);

select * from employees where salary = (
  select max(salary) from employees where salary < (select max(salary) from employees));

select department from employees group by department having avg(salary) > (select avg(salary) from employees);

select * from employees where salary in  (select max(salary) from employees where salary < (select max(salary) from employees group by department));

