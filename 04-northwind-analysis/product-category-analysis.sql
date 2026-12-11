-- Product and Category Analysis
-- Database: PostgreSQL
-- Dataset: Northwind
-- Purpose: Analyzing product distribution and pricing


-- 01. Products and their categories
-- Retrieve matching products and categories,
-- ordered by unit price.

SELECT product_name,
       category_name,
       unit_price
FROM products
INNER JOIN categories
    ON products.category_id = categories.category_id
ORDER BY unit_price DESC;


-- 02. Category performance analysis
-- Analyze categories containing more than 5 products.

SELECT category_name,
       COUNT(product_id) AS product_count,
       ROUND(AVG(unit_price)::numeric, 2) AS avg_price
FROM products
INNER JOIN categories
    ON products.category_id = categories.category_id
GROUP BY categories.category_id, category_name
HAVING COUNT(product_id) > 5
ORDER BY product_count DESC;


-- 03. Complete product catalog
-- Include products without matching categories.

SELECT product_name,
       category_name,
       unit_price
FROM products
LEFT JOIN categories
    ON products.category_id = categories.category_id
ORDER BY product_name ASC;


-- 04. Comprehensive category pricing analysis
-- Include categories with up to 10 products,
-- including categories without products.

SELECT category_name,
       COUNT(product_id) AS product_count,
       COALESCE(MIN(unit_price), 0) AS min_price,
       COALESCE(MAX(unit_price), 0) AS max_price,
       COALESCE(AVG(unit_price), 0) AS avg_price
FROM categories
LEFT JOIN products
    ON categories.category_id = products.category_id
GROUP BY categories.category_id, category_name
HAVING COUNT(product_id) <= 10
ORDER BY avg_price DESC;
