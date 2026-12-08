CREATE DATABASE kenya_store_db;
create schema project;
set search_path to project;

CREATE TABLE customers ( customer_id  INTEGER PRIMARY KEY,
full_name    VARCHAR(100),
gender       VARCHAR(10),
county       VARCHAR(50), 
signup_date  DATE );

CREATE TABLE orders ( 
order_id        INTEGER PRIMARY KEY, 
customer_id     INTEGER references customers(customer_id), 
order_date      DATE,
product         VARCHAR(100),
category        VARCHAR(50),
amount          NUMERIC(12,2), 
payment_method  VARCHAR(30), 
status          VARCHAR(20) );

select * from customers;

--QUESTION 1
SELECT full_name, county
FROM customers;

--QUESTION 2
SELECT *
FROM customers
WHERE county = 'Nairobi';

--QUESTION 3
SELECT *
FROM orders
WHERE amount > 5000
ORDER BY amount DESC;

--QUESTION 4
SELECT order_id, product, amount
FROM orders
ORDER BY amount DESC
LIMIT 5;

--QUESTION 5
SELECT *
FROM orders
WHERE status = 'Completed'
  AND payment_method = 'M-Pesa';

--QUESTION 6
SELECT COUNT(DISTINCT county) AS distinct_counties
FROM customers;

--QUESTION 7
SELECT COUNT(*) AS total_orders
FROM orders;

--QUESTION 8
SELECT SUM(amount) AS total_revenue
FROM orders;

--QUESTION 9
SELECT ROUND(AVG(amount), 2) AS average_order_amount
FROM orders;

--QUESTION 10
SELECT payment_method, COUNT(*) AS num_orders
FROM orders
GROUP BY payment_method;

--QUESTION 11
SELECT county, COUNT(*) AS num_customers
FROM customers
GROUP BY county
ORDER BY num_customers DESC;

--QUESTION 12
SELECT status, SUM(amount) AS total_amount
FROM orders
GROUP BY status;

--QUESTION 13
SELECT county, COUNT(*) AS num_customers
FROM customers
GROUP BY county
HAVING COUNT(*) > 10
ORDER BY num_customers DESC;

--QUESTION 14
SELECT o.order_id, o.product, o.amount, c.full_name, c.county
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

--QUESTION 15
SELECT c.full_name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;

