-- Fix for Cart ID Generation
-- Since cart.id is not auto_increment, we need to ensure hibernate_sequence is properly set

-- Check current max cart id
SELECT COALESCE(MAX(id), 0) + 1 as next_cart_id FROM cart;

-- Update hibernate_sequence to be higher than max cart id
TRUNCATE TABLE hibernate_sequence;
INSERT INTO hibernate_sequence (next_val) 
VALUES ((SELECT COALESCE(MAX(id), 0) + 1 FROM cart));

-- Verify
SELECT * FROM hibernate_sequence;
