-- USE EXISTING DATABASE
USE EmployeeDB;
GO

-- 1. CREATE TABLE: DEPARTMENT
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Department')
BEGIN
    CREATE TABLE Department (
        dept_id INT IDENTITY(1,1) PRIMARY KEY,
        dept_name VARCHAR(100) NOT NULL,
        location VARCHAR(100)
    );
END
GO

-- 2. CREATE TABLE: EMPLOYEE
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Employee')
BEGIN
    CREATE TABLE Employee (
        emp_id INT IDENTITY(1,1) PRIMARY KEY,
        emp_name VARCHAR(100) NOT NULL,
        email VARCHAR(100) UNIQUE NOT NULL,
        phone VARCHAR(15),
        salary DECIMAL(10,2),
        dept_id INT,
        joining_date DATE,
        FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
    );
END
GO

-- 3. INSERT SAMPLE DEPARTMENTS
INSERT INTO Department (dept_name, location) VALUES
('Human Resources', 'Mumbai'),
('IT', 'Pune'),
('Finance', 'Delhi'),
('Marketing', 'Bangalore');
GO

-- 4. INSERT SAMPLE EMPLOYEES
INSERT INTO Employee (emp_name, email, phone, salary, dept_id, joining_date) VALUES
('Rohan Patil', 'rohan.patil@example.com', '9876543210', 55000, 2, '2023-01-12'),
('Sneha Sharma', 'sneha.sharma@example.com', '9898989898', 65000, 3, '2023-03-21'),
('Amit Desai', 'amit.desai@example.com', '9123456780', 45000, 1, '2022-11-10'),
('Priya Kumar', 'priya.kumar@example.com', '9988776655', 70000, 2, '2024-02-15');
GO

-- 5. FETCH ALL EMPLOYEES
SELECT * FROM Employee;
GO

-- 6. JOIN QUERY
SELECT 
    e.emp_id,
    e.emp_name,
    e.salary,
    d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id;
GO

-- 7. UPDATE SAMPLE
UPDATE Employee
SET salary = salary + 5000
WHERE emp_id = 1;
GO

-- 8. DELETE SAMPLE
DELETE FROM Employee
WHERE emp_id = 3;
GO

-- 9. AGGREGATE REPORT
SELECT 
    dept_id,
    COUNT(emp_id) AS total_employees,
    AVG(salary) AS avg_salary,
    MAX(salary) AS highest_salary
FROM Employee
GROUP BY dept_id;
GO
