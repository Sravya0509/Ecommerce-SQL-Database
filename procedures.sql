-- ===========================================
-- E-Commerce Database Management System
-- File: procedures.sql
-- Description: Stored Procedures
-- ===========================================

USE EcommerceDB;

DELIMITER $$

CREATE PROCEDURE GetAllCustomers()
BEGIN
    SELECT * FROM Customers;
END $$

CREATE PROCEDURE GetAllProducts()
BEGIN
    SELECT * FROM Products;
END $$

CREATE PROCEDURE GetOrdersByCustomer(IN cust_id INT)
BEGIN
    SELECT *
    FROM Orders
    WHERE customer_id = cust_id;
END $$

CREATE PROCEDURE GetProductsAbovePrice(IN min_price DECIMAL(10,2))
BEGIN
    SELECT *
    FROM Products
    WHERE price > min_price;
END $$

CREATE PROCEDURE GetSuccessfulPayments()
BEGIN
    SELECT *
    FROM Payments
    WHERE payment_status='Success';
END $$

DELIMITER ;