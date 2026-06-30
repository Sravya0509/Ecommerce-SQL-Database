-- ===========================================
-- E-Commerce Database Management System
-- File: views.sql
-- Description: SQL Views
-- ===========================================

USE EcommerceDB;

-- ===========================================
-- View 1: Customer Orders
-- ===========================================

CREATE VIEW CustomerOrders AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date,
    o.total_amount,
    o.order_status
FROM Customers c
JOIN Orders o
ON c.customer_id = o.customer_id;

-- ===========================================
-- View 2: Product Details
-- ===========================================

CREATE VIEW ProductDetails AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.brand,
    p.price,
    p.stock
FROM Products p
JOIN Categories c
ON p.category_id = c.category_id;

-- ===========================================
-- View 3: Payment Details
-- ===========================================

CREATE VIEW PaymentDetails AS
SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    p.payment_method,
    p.payment_status,
    p.transaction_id
FROM Payments p
JOIN Orders o
ON p.order_id = o.order_id
JOIN Customers c
ON o.customer_id = c.customer_id;

-- ===========================================
-- View 4: Shipping Details
-- ===========================================

CREATE VIEW ShippingDetails AS
SELECT
    o.order_id,
    c.first_name,
    s.courier_name,
    s.tracking_number,
    s.shipping_status,
    s.delivery_date
FROM Shipping s
JOIN Orders o
ON s.order_id = o.order_id
JOIN Customers c
ON o.customer_id = c.customer_id;

-- ===========================================
-- View 5: Product Reviews
-- ===========================================

CREATE VIEW ProductReviews AS
SELECT
    p.product_name,
    c.first_name,
    r.rating,
    r.review_text,
    r.review_date
FROM Reviews r
JOIN Products p
ON r.product_id = p.product_id
JOIN Customers c
ON r.customer_id = c.customer_id;

-- ===========================================
-- View 6: Order Summary
-- ===========================================

CREATE VIEW OrderSummary AS
SELECT
    o.order_id,
    c.first_name,
    p.product_name,
    oi.quantity,
    oi.price,
    o.total_amount,
    o.order_status
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
JOIN Order_Items oi
ON o.order_id = oi.order_id
JOIN Products p
ON oi.product_id = p.product_id;