-- Question 4: (Aggregate Functions + GROUP BY)

-- You have a table named `Orders` with the following columns:
-- - id
-- - customer_name
-- - order_date
-- - total_price

-- Write an SQL query that displays each customer's name along with the total amount they
-- paid in orders

SELECT customer_name "Customer's name", SUM(total_price) AS "Total Amount Paid"
FROM Orders
GROUP BY customer_name;

--============================================================================================

-- Question 5: Use HR schema:

-- 1- From `payments` table, return the total purchase amount.

SELECT SUM(amount) AS "Total Purchase Amount"
FROM payments;

-- 2- From `customers` table, write a query to retrieve the number of customers in each city,

SELECT city AS "City", COUNT(*) AS "Number of Customers"
FROM customers
GROUP BY city
ORDER BY COUNT(*) DESC;

-- 3- Get the highest payment made.

SELECT MAX(AMOUNT) AS "Highest Payment"
FROM payments;

-- 4- List the payment dates made in the year 2005

SELECT payment_date AS "Payment Dates in 2005"
FROM payments
WHERE EXTRACT(YEAR FROM payment_date) = 2005;

-- 5- Display all employees whose names start with 'A'.

SELECT name AS "Employee Name"
FROM employees
WHERE name LIKE 'A%';

-- 6- Show the number of different job titles in the company

SELECT COUNT(DISTINCT job_title) AS "Number of Different Job Titles"
FROM employees;
