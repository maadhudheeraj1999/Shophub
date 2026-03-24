-- Quick Setup Script for E-commerce Database
-- Run this ONCE before starting the application

USE ecommjava;

-- 1. Ensure hibernate_sequence exists and is initialized
CREATE TABLE IF NOT EXISTS hibernate_sequence (
    next_val BIGINT
);

-- 2. Initialize hibernate_sequence with proper value
-- This ensures cart IDs start from the correct number
TRUNCATE TABLE hibernate_sequence;
INSERT INTO hibernate_sequence (next_val) 
VALUES ((SELECT COALESCE(MAX(id), 0) + 1 FROM cart));

-- 3. Verify setup
SELECT 'Database Setup Complete!' as status;
SELECT * FROM hibernate_sequence;
SELECT COUNT(*) as customer_count FROM customer;
SELECT COUNT(*) as product_count FROM product;
SELECT COUNT(*) as category_count FROM category;
SELECT COUNT(*) as cart_count FROM cart;
SELECT COUNT(*) as cart_product_count FROM cart_product;

-- 4. Show default users
SELECT id, username, role FROM customer;
