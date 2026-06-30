-- ===========================================
-- E-Commerce Database Management System
-- File: indexes.sql
-- Description: Database Indexes
-- ===========================================

USE EcommerceDB;

CREATE INDEX idx_product_name
ON Products(product_name);

CREATE INDEX idx_customer_email
ON Customers(email);

CREATE INDEX idx_customer_orders
ON Orders(customer_id);

CREATE INDEX idx_payment_status
ON Payments(payment_status);

CREATE INDEX idx_review_rating
ON Reviews(rating);

CREATE INDEX idx_category_price
ON Products(category_id, price);