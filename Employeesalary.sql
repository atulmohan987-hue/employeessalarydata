CREATE DATABASE Employee_Management;
USE  Employee_Management;

CREATE TABLE Departments (
dept_id INT PRIMARY KEY AUTO_INCREMENT,
dept_name VARCHAR(100),
location VARCHAR (100)
);
CREATE TABLE Employees (
  emp_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100),
  phone VARCHAR(15),
  hire_date DATE,
  dept_id INT,
  FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);
CREATE TABLE Projects (
  project_id INT PRIMARY KEY AUTO_INCREMENT,
  project_name VARCHAR(100),
  start_date DATE,
  end_date DATE
);

CREATE TABLE Employee_Project_Assignments (
  emp_id INT,
  project_id INT,
  role VARCHAR(50),
  assigned_date DATE,
  PRIMARY KEY (emp_id, project_id),
  FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
  FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

INSERT INTO Departments (dept_name, location)
VALUES ('IT', 'Bangalore'),
       ('HR', 'Mumbai'),
       ('Finance', 'Delhi');

INSERT INTO Employees (first_name, last_name, email, phone, hire_date, dept_id)
VALUES ('Atul', 'Mishra', 'atul@company.com', '9876543210', '2022-01-10', 1),
       ('Priya', 'Sharma', 'priya@company.com', '9988776655', '2023-02-15', 2),
       ('Rohan', 'Patel', 'rohan@company.com', '8877665544', '2021-09-20', 3);

INSERT INTO Salaries (emp_id, base_salary, bonus, salary_month)
VALUES (1, 45000, 5000, 'September'),
       (2, 40000, 2000, 'September'),
       (3, 55000, 7000, 'September');
       SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Salaries;
       SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    d.dept_name,
    d.location,
    s.base_salary,
    s.bonus,
    (s.base_salary + s.bonus) AS total_salary
FROM Employees e
JOIN Departments d 
    ON e.dept_id = d.dept_id
JOIN Salaries s 
    ON e.emp_id = s.emp_id;
       
       SELECT DISTINCT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.dept_name,
    d.location,
    s.base_salary,
    s.bonus,
    (s.base_salary + s.bonus) AS total_salary
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
JOIN Salaries s ON e.emp_id = s.emp_id;