-- ===========================================
-- E-Commerce Database Management System
-- File: queries.sql
-- Description: SQL Queries
-- ===========================================

USE EcommerceDB;

-- =====================================================
-- BASIC SELECT QUERIES
-- =====================================================

SELECT * FROM Customers;

SELECT * FROM Products;

SELECT * FROM Categories;

SELECT * FROM Orders;

SELECT * FROM Order_Items;

SELECT * FROM Payments;

SELECT * FROM Shipping;

SELECT * FROM Reviews;

-- =====================================================
-- WHERE CLAUSE
-- =====================================================

SELECT *
FROM Products
WHERE price > 50000;

SELECT *
FROM Orders
WHERE order_status = 'Delivered';

SELECT *
FROM Payments
WHERE payment_status = 'Success';

SELECT *
FROM Customers
WHERE city = 'Hyderabad';

SELECT *
FROM Products
WHERE stock < 20;

-- =====================================================
-- ORDER BY
-- =====================================================

SELECT *
FROM Products
ORDER BY price DESC;

SELECT *
FROM Customers
ORDER BY first_name ASC;

SELECT *
FROM Orders
ORDER BY order_date DESC;

-- =====================================================
-- LIMIT
-- =====================================================

SELECT *
FROM Products
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM Orders
LIMIT 3;

-- =====================================================
-- DISTINCT
-- =====================================================

SELECT DISTINCT city
FROM Customers;

SELECT DISTINCT payment_method
FROM Payments;

SELECT DISTINCT brand
FROM Products;

-- =====================================================
-- AGGREGATE FUNCTIONS
-- =====================================================

SELECT COUNT(*) AS TotalCustomers
FROM Customers;

SELECT COUNT(*) AS TotalOrders
FROM Orders;

SELECT SUM(total_amount) AS TotalRevenue
FROM Orders;

SELECT AVG(price) AS AveragePrice
FROM Products;

SELECT MAX(price) AS HighestPrice
FROM Products;

SELECT MIN(price) AS LowestPrice
FROM Products;

-- =====================================================
-- GROUP BY
-- =====================================================

SELECT customer_id,
SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id;

SELECT category_id,
COUNT(*) AS TotalProducts
FROM Products
GROUP BY category_id;

SELECT product_id,
AVG(rating) AS AverageRating
FROM Reviews
GROUP BY product_id;

SELECT payment_status,
COUNT(*) AS TotalPayments
FROM Payments
GROUP BY payment_status;

-- =====================================================
-- HAVING
-- =====================================================

SELECT customer_id,
SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 10000;

SELECT category_id,
COUNT(*) AS TotalProducts
FROM Products
GROUP BY category_id
HAVING COUNT(*) >= 2;

-- =====================================================
-- INNER JOIN
-- =====================================================

SELECT
c.first_name,
c.last_name,
o.order_id,
o.total_amount
FROM Customers c
INNER JOIN Orders o
ON c.customer_id = o.customer_id;

-- =====================================================
-- LEFT JOIN
-- =====================================================

SELECT
c.first_name,
o.order_id
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;

-- =====================================================
-- RIGHT JOIN
-- =====================================================

SELECT
c.first_name,
o.order_id
FROM Customers c
RIGHT JOIN Orders o
ON c.customer_id = o.customer_id;

-- =====================================================
-- MULTIPLE JOINS
-- =====================================================

SELECT
c.first_name,
p.product_name,
oi.quantity,
o.total_amount
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id;

SELECT
c.first_name,
p.product_name,
pay.payment_method,
pay.payment_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id
JOIN Payments pay
ON o.order_id = pay.order_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id;

-- =====================================================
-- SUBQUERIES
-- =====================================================

SELECT product_name,
price
FROM Products
WHERE price >
(
SELECT AVG(price)
FROM Products
);

SELECT *
FROM Customers
WHERE customer_id IN
(
SELECT customer_id
FROM Orders
);

SELECT *
FROM Products
WHERE product_id IN
(
SELECT product_id
FROM Reviews
);

-- =====================================================
-- CTE (COMMON TABLE EXPRESSIONS)
-- =====================================================

WITH AveragePrice AS
(
SELECT AVG(price) AS avg_price
FROM Products
)

SELECT product_name,
price
FROM Products,
AveragePrice
WHERE price > avg_price;

WITH CustomerSpending AS
(
SELECT
customer_id,
SUM(total_amount) AS TotalSpent
FROM Orders
GROUP BY customer_id
)

SELECT *
FROM CustomerSpending
WHERE TotalSpent > 10000;

WITH ProductSales AS
(
SELECT
product_id,
SUM(quantity) AS TotalQuantity
FROM Order_Items
GROUP BY product_id
)

SELECT *
FROM ProductSales;

WITH AverageRating AS
(
SELECT
product_id,
AVG(rating) AS AverageRating
FROM Reviews
GROUP BY product_id
)

SELECT *
FROM AverageRating;

-- =====================================================
-- WINDOW FUNCTIONS
-- =====================================================

SELECT
product_name,
price,
ROW_NUMBER()
OVER(ORDER BY price DESC) AS RowNumber
FROM Products;

SELECT
product_name,
price,
RANK()
OVER(ORDER BY price DESC) AS ProductRank
FROM Products;

SELECT
product_name,
price,
DENSE_RANK()
OVER(ORDER BY price DESC) AS DenseRank
FROM Products;

SELECT
order_id,
total_amount,
LAG(total_amount)
OVER(ORDER BY order_date) AS PreviousOrder
FROM Orders;

SELECT
order_id,
total_amount,
LEAD(total_amount)
OVER(ORDER BY order_date) AS NextOrder
FROM Orders;

SELECT
product_name,
category_id,
price,
RANK()
OVER(
PARTITION BY category_id
ORDER BY price DESC
) AS CategoryRank
FROM Products;

-- =====================================================
-- LIKE OPERATOR
-- =====================================================

SELECT *
FROM Customers
WHERE first_name LIKE 'R%';

SELECT *
FROM Products
WHERE product_name LIKE '%Phone%';

-- =====================================================
-- BETWEEN
-- =====================================================

SELECT *
FROM Products
WHERE price BETWEEN 5000 AND 80000;

-- =====================================================
-- IN OPERATOR
-- =====================================================

SELECT *
FROM Orders
WHERE order_status IN ('Delivered','Shipped');

-- =====================================================
-- IS NULL
-- =====================================================

SELECT *
FROM Shipping
WHERE delivery_date IS NULL;

-- =====================================================
-- DATE FUNCTIONS
-- =====================================================

SELECT *
FROM Orders
WHERE order_date >= '2026-06-05';

-- =====================================================
-- STRING FUNCTIONS
-- =====================================================

SELECT
UPPER(first_name)
FROM Customers;

SELECT
LOWER(email)
FROM Customers;

SELECT
CONCAT(first_name,' ',last_name) AS FullName
FROM Customers;

-- =====================================================
-- NUMERIC FUNCTIONS
-- =====================================================

SELECT
ROUND(AVG(price),2)
FROM Products;

SELECT
ABS(-500);

-- =====================================================
-- END OF FILE
-- =====================================================