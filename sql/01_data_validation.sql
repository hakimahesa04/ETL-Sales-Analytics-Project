
-- ==========================================
-- 01. DATA VALIDATION
-- ETL Sales Analytics Project
-- Database: Neon PostgreSQL
-- ==========================================


-- 1. Record Count Validation
-- Memeriksa jumlah record setiap tabel

SELECT 'customers' AS table_name, COUNT(*) AS total_records FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'product_categories', COUNT(*) FROM product_categories
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'coupons', COUNT(*) FROM coupons
UNION ALL
SELECT 'login_attempts', COUNT(*) FROM login_attempts;


-- 2. Primary Key Candidate Validation
-- Memeriksa NULL dan duplikasi pada kolom ID

SELECT
    'customers' AS table_name,
    COUNT(*) AS total_records,
    COUNT(id) AS non_null_ids,
    COUNT(DISTINCT id) AS unique_ids
FROM customers

UNION ALL

SELECT 'orders', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM order_items

UNION ALL

SELECT 'products', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM products

UNION ALL

SELECT 'product_categories', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM product_categories

UNION ALL

SELECT 'suppliers', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM suppliers

UNION ALL

SELECT 'coupons', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM coupons

UNION ALL

SELECT 'login_attempts', COUNT(*), COUNT(id), COUNT(DISTINCT id)
FROM login_attempts;


-- 3. Foreign Key Validation
-- Memeriksa referential integrity antar tabel

SELECT
    'orders.customer_id -> customers.id' AS relationship,
    COUNT(*) AS total_records,
    COUNT(c.id) AS matched_records,
    COUNT(o.customer_id) - COUNT(c.id) AS unmatched_records
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.id

UNION ALL

SELECT
    'order_items.order_id -> orders.id',
    COUNT(*),
    COUNT(o.id),
    COUNT(oi.order_id) - COUNT(o.id)
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.id

UNION ALL

SELECT
    'order_items.product_id -> products.id',
    COUNT(*),
    COUNT(p.id),
    COUNT(oi.product_id) - COUNT(p.id)
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.id

UNION ALL

SELECT
    'products.category_id -> product_categories.id',
    COUNT(*),
    COUNT(pc.id),
    COUNT(p.category_id) - COUNT(pc.id)
FROM products p
LEFT JOIN product_categories pc
    ON p.category_id = pc.id

UNION ALL

SELECT
    'products.supplier_id -> suppliers.id',
    COUNT(*),
    COUNT(s.id),
    COUNT(p.supplier_id) - COUNT(s.id)
FROM products p
LEFT JOIN suppliers s
    ON p.supplier_id = s.id

UNION ALL

SELECT
    'login_attempts.customer_id -> customers.id',
    COUNT(*),
    COUNT(c.id),
    COUNT(la.customer_id) - COUNT(c.id)
FROM login_attempts la
LEFT JOIN customers c
    ON la.customer_id = c.id;


-- 4. Identify Unmatched Customer References
-- Mengidentifikasi 45 customer_id yang tidak ditemukan

SELECT
    la.customer_id,
    COUNT(*) AS total_attempts
FROM login_attempts la
LEFT JOIN customers c
    ON la.customer_id = c.id
WHERE c.id IS NULL
GROUP BY la.customer_id
ORDER BY total_attempts DESC;
