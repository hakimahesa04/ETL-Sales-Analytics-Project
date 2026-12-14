
-- =====================================================
-- PROJECT: ETL Sales Analytics
-- FILE: 02_data_modeling.sql
-- PURPOSE: Document and explore logical data relationships
-- DATABASE: Neon PostgreSQL
-- =====================================================


-- 1. CUSTOMER TO ORDERS
-- One customer can have multiple orders.

SELECT
    c.id AS customer_id,
    COUNT(o.id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.id = o.customer_id
GROUP BY c.id
ORDER BY total_orders DESC;


-- 2. ORDERS TO ORDER ITEMS
-- One order can contain multiple order items.

SELECT
    o.id AS order_id,
    COUNT(oi.id) AS total_items
FROM orders o
LEFT JOIN order_items oi
    ON o.id = oi.order_id
GROUP BY o.id
ORDER BY total_items DESC;


-- 3. PRODUCTS TO PRODUCT CATEGORIES
-- Each product is associated with a category.

SELECT
    p.id AS product_id,
    p.name AS product_name,
    pc.id AS category_id,
    pc.name AS category_name
FROM products p
LEFT JOIN product_categories pc
    ON p.category_id = pc.id;


-- 4. PRODUCTS TO SUPPLIERS
-- Each product is associated with a supplier.

SELECT
    p.id AS product_id,
    p.name AS product_name,
    s.id AS supplier_id,
    s.name AS supplier_name,
    s.country AS supplier_country
FROM products p
LEFT JOIN suppliers s
    ON p.supplier_id = s.id;


-- 5. ORDER ITEMS TO PRODUCTS
-- Each order item references a product.

SELECT
    oi.id AS order_item_id,
    oi.order_id,
    oi.product_id,
    p.name AS product_name,
    oi.amount
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.id;


-- 6. LOGIN ATTEMPTS TO CUSTOMERS
-- Some login attempts have no matching customer.
-- 45 unmatched customer_id records were identified.
-- These records require further investigation.

SELECT
    la.customer_id,
    COUNT(*) AS total_attempts
FROM login_attempts la
LEFT JOIN customers c
    ON la.customer_id = c.id
WHERE c.id IS NULL
GROUP BY la.customer_id
ORDER BY total_attempts DESC;


-- =====================================================
-- END OF DATA MODELING EXPLORATION
-- =====================================================
