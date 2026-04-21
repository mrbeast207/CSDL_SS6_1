create database k;
use k;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    salary DECIMAL(15, 2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'Kinh doanh'),
(2, 'Công nghệ thông tin'),
(3, 'Nhân sự');
INSERT INTO employees (emp_id, emp_name, salary, dept_id) VALUES
(101, 'Nguyễn Văn A', 15000000, 1),
(102, 'Trần Thị B', 20000000, 2),
(103, 'Lê Văn C', 18000000, 1),
(104, 'Phạm Thị D', 25000000, 2),
(105, 'Hoàng Văn E', 12000000, 3),
(106, 'Đỗ Thị F', 17000000, NULL); 
SELECT d.dept_name, SUM(e.salary) AS tong_luong
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;       