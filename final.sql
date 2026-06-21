create database course_management;
use course_management;
CREATE TABLE departments(
   department_id INT PRIMARY KEY,
   department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(1,'IT'),
(2,'HR'),
(3,'Marketing'),
(4,'Finance');

CREATE TABLE employees(
   employee_id INT PRIMARY KEY,
   full_name VARCHAR(100),
   gender VARCHAR(10),
   salary DECIMAL(10,2),
   hire_date DATE,
   department_id INT,
   FOREIGN KEY(department_id) REFERENCES departments(department_id)
);

INSERT INTO employees VALUES
(1,'Nguyen Van An','Male',15000000,'2024-03-15',1),
(2,'Tran Thi Binh','Female',12000000,'2023-08-10',2),
(3,'Le Van Cuong','Male',18000000,'2025-01-20',1),
(4,'Pham Thi Dung','Female',14000000,'2022-11-01',3),
(5,'Hoang Van Em','Male',10000000,'2024-06-15',1),
(6,'Nguyen Thi Giang','Female',16000000,'2025-03-10',2),
(7,'Do Van Hung','Male',9000000,'2024-01-10',4),
(8,'Le Thi Hoa','Female',22000000,'2023-12-01',3),
(9,'Tran Van Khoa','Male',17000000,'2025-04-20',1),
(10,'Pham Thi Lan','Female',11000000,'2024-08-15',2);
-- cau1
SELECT 
    employee_id AS "Employee ID", 
    full_name AS "Employee Name", 
    salary AS "Monthly Salary"
FROM employees;
-- cau2
SELECT 
    full_name AS "Tên nhân viên", 
    (salary * 12) AS "Annual Salary"
FROM employees;
-- cau3
SELECT 
    full_name AS "Name", 
    hire_date AS "Start Date"
FROM employees;
-- cau4
SELECT COUNT(*) AS total_employees FROM employees;
-- cau5
SELECT SUM(salary) AS total_salary_fund FROM employees;
-- cau6
SELECT AVG(salary) AS average_salary FROM employees;
-- cau7
SELECT MAX(salary) AS max_salary FROM employees;
-- cau8
SELECT MIN(salary) AS min_salary FROM employees;
-- cau9
SELECT 
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary
FROM employees;
-- cau10
SELECT 
    department_id, 
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id;
-- cau11
SELECT 
    department_id, 
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id;
-- cau12
SELECT 
    department_id, 
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id;
-- cau13
SELECT 
    department_id, 
    MAX(salary) AS max_salary
FROM employees
GROUP BY department_id;
-- cau14
SELECT 
    department_id, 
    MIN(salary) AS min_salary
FROM employees
GROUP BY department_id;
-- cau15
SELECT 
    department_id, 
    COUNT(*) AS total_employee
FROM employees
GROUP BY department_id
HAVING COUNT(*) >= 3;
-- cau16
SELECT 
    department_id, 
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING SUM(salary) > 35000000;
-- cau17
SELECT 
    department_id, 
    AVG(salary) AS average_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 14000000;
-- cau18
SELECT 
    department_id, 
    COUNT(*) AS total_employee,
    SUM(salary) AS total_salary
FROM employees
GROUP BY department_id
HAVING COUNT(*) > 2 AND SUM(salary) > 30000000;
-- cau19
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);
-- cau20
SELECT * FROM employees
WHERE salary = (SELECT MIN(salary) FROM employees);
-- cau21
SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);
-- cau22
SELECT * FROM employees
WHERE salary < (SELECT AVG(salary) FROM employees);
-- cau23
SELECT * FROM employees
WHERE department_id = (
    SELECT department_id 
    FROM employees 
    WHERE full_name = 'Nguyen Van An'
);
-- cau24
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);
-- cau25
SELECT 
    e.full_name AS "Tên nhân viên", 
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;
-- cau26
SELECT 
    e.full_name AS "Tên nhân viên", 
    e.gender AS "Giới tính",
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;
-- cau27
SELECT 
    e.full_name AS "Tên nhân viên", 
    e.salary AS "Lương",
    d.department_name AS "Tên phòng ban"
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
ORDER BY e.salary DESC;
-- cau28
SELECT 
    d.department_name, 
    COUNT(e.employee_id) AS total_employee
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
-- cau29
SELECT e.* FROM employees e
WHERE e.salary = (
    SELECT MAX(salary) 
    FROM employees 
    WHERE department_id = e.department_id
);
-- cau30
SELECT 
    d.department_name, 
    AVG(e.salary) AS average_salary
FROM departments d
INNER JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING AVG(e.salary) > (SELECT AVG(salary) FROM employees);

