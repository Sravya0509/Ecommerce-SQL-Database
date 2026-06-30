-- ===========================================
-- E-Commerce Database Management System
-- File: triggers.sql
-- Description: Database Triggers
-- ===========================================

USE EcommerceDB;

DELIMITER $$

-- Automatically reduce stock after order

CREATE TRIGGER UpdateStockAfterOrder

AFTER INSERT ON Order_Items

FOR EACH ROW

BEGIN

UPDATE Products

SET stock = stock - NEW.quantity

WHERE product_id = NEW.product_id;

END $$

-- Prevent ordering more than available stock

CREATE TRIGGER CheckStock

BEFORE INSERT ON Order_Items

FOR EACH ROW

BEGIN

DECLARE available_stock INT;

SELECT stock
INTO available_stock
FROM Products
WHERE product_id = NEW.product_id;

IF available_stock < NEW.quantity THEN

SIGNAL SQLSTATE '45000'

SET MESSAGE_TEXT='Not enough stock available';

END IF;

END $$

DELIMITER ;