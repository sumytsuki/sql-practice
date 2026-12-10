-- Order Analysis
-- Database: PostgreSQL
-- Dataset: Orders and Order Details
-- Purpose: Analyzing orders using JOIN and aggregate functions


-- 01. Retrieve all orders and their details

SELECT o.order_id,
       od.price
FROM orders AS o
LEFT JOIN order_details AS od
    ON o.order_id = od.order_id;


-- 02. Calculate the total amount of each order

SELECT o.order_id,
       SUM(od.price) AS total_amount
FROM orders AS o
LEFT JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.order_id
ORDER BY total_amount DESC NULLS LAST;


-- 03. Count detail records and calculate order totals
-- Include orders without matching detail records.

SELECT o.order_id,
       COUNT(od.order_id) AS detail_count,
       COALESCE(SUM(od.price), 0) AS total_amount
FROM orders AS o
LEFT JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.order_id
ORDER BY total_amount DESC;


-- 04. Identify orders without detail records

SELECT o.order_id
FROM orders AS o
LEFT JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE od.order_id IS NULL;


-- 05. Retrieve orders with a total amount above 200

SELECT o.order_id,
       SUM(od.price) AS total_amount
FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.order_id
HAVING SUM(od.price) > 200
ORDER BY total_amount DESC;
