-- ===========================================
-- E-Commerce Database Management System
-- File: schema.sql
-- Description: Database schema creation
-- ===========================================

-- Create Database
CREATE DATABASE EcommerceDB;

-- Select Database
USE EcommerceDB;

-- ===========================================
-- Customers Table
-- ===========================================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(50),
    state VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===========================================
-- Categories Table
-- ===========================================

CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- ===========================================
-- Products Table
-- ===========================================

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    brand VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
);

-- ===========================================
-- Orders Table
-- ===========================================

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id)
);

-- ===========================================
-- Order Items Table
-- ===========================================

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);

-- ===========================================
-- Payments Table
-- ===========================================

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(30),
    payment_status VARCHAR(30),
    transaction_id VARCHAR(100),
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);

-- ===========================================
-- Shipping Table
-- ===========================================

CREATE TABLE Shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    courier_name VARCHAR(100),
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(30),
    delivery_date DATE,
    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id)
);

-- ===========================================
-- Reviews Table
-- ===========================================

CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    rating INT,
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id)
        REFERENCES Products(product_id)
);