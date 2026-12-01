-- 1- Assume you have a table named 'sales' with the following columns:

-- (sale_id, product_id, amount, sale_date)
-- Write an SQL query to calculate the total sales for each product.

SELECT SUM(amount) AS total_sales, product_id
FROM sales
GROUP BY product_id;

--====================================================================================

-- 2- Assume you have two tables:

-- 1. Orders table with the following columns: (order_id, customer_id, order_date)
-- 2. Customer table with the following columns: (customer_id, customer_name)


-- Write an SQL query to display the customer name along with their order dates

SELECT c.customer_name "Customer's name", o.order_date "Order date"
FROM Customer c JOIN Orders o
ON c.customer_id = o.customer_id;

--===================================================================================

-- 3- Assume you have a table called 'employees' with the following columns:

-- - employee_id, name, salary

-- Write an SQL query to display employee names whose salary is greater than the average salary.

SELECT name 
FROM employees
WHERE salary > AVG(salary);

--===================================================================================

-- 4- Assume you have a table called 'employees' with the following columns:

-- - employee_id, name, department_id, salary

-- Write an SQL query to display department names that have more than 3 employees and
-- an average salary greater than 5000.

SELECT department_id
FROM employees
HAVING COUNT(employee_id) > 3 AND AVG(salary) > 5000;

--=====================================================================================

-- 5- Assume you have two tables:

-- 1. Orders table with the following columns: (order_id, customer_id)
-- 2. Customer table with the following columns (customer_id, customer_name)

-- Write an SQL query to display customer names with their order IDs, including
-- customers who have no orders.

SELECT c.customer_name "Customer's name", o.order_id "Order's ID"
FROM Customer c 
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

--=====================================================================================

-- 6- You have three tables:

--  1- employees with columns:
--  - employee_id (INT)
--   - name (VARCHAR)
--  - department_id (INT)

--  2- departments with columns:
--  - department_id (INT)
--  - department_name (VARCHAR)

--  3- Salaries with columns:
--  - employee_id (INT)
--  - salary (DECIMAL)


-- Write a query to get the name of employees, their department name, and their salary.

SELECT e.name "Employee's name", d.department_name "Department's name", s.salary "Employee's salary"
FROM departments d 
JOIN employees e ON d.department_id = e.department_id
JOIN Salaries s ON e.employee_id = s.employee_id

--========================================================================================

--7-(it's answer is found in a folder called "API's Q")