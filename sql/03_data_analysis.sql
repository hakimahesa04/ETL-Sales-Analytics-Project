
-- =====================================================
-- PROJECT: ETL Sales Analytics
-- FILE: 03_data_analysis.sql
-- PURPOSE: Sales analysis for Tableau dashboard
-- DATABASE: Neon PostgreSQL
-- DATA PERIOD: February 1-20, 2023
-- =====================================================


-- 1. TOTAL SALES
-- Calculate total revenue.

SELECT
    SUM(total_sales) AS total_sales
FROM fact_sales;


-- 2. TOTAL UNITS SOLD
-- Calculate total quantity of products sold.

SELECT
    SUM(amount) AS total_units_sold
FROM fact_sales;


-- 3. TOTAL ORDERS
-- Count distinct orders.

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales;


-- 4. TOTAL PRODUCTS
-- Count distinct products sold.

SELECT
    COUNT(DISTINCT product_id) AS total_products
FROM fact_sales;


-- 5. SALES TREND
-- Analyze daily sales performance.

SELECT
    tanggal,
    SUM(total_sales) AS total_sales,
    SUM(amount) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales
GROUP BY tanggal
ORDER BY tanggal;


-- 6. SALES BY PRODUCT CATEGORY
-- Compare sales performance across categories.

SELECT
    category_name,
    SUM(total_sales) AS total_sales,
    SUM(amount) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales
GROUP BY category_name
ORDER BY total_sales DESC;


-- 7. TOP 10 PRODUCTS BY SALES
-- Identify the products generating the highest revenue.

SELECT
    product_id,
    product_name,
    SUM(amount) AS total_units_sold,
    SUM(total_sales) AS total_sales
FROM fact_sales
GROUP BY product_id, product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 8. SALES BY SUPPLIER COUNTRY
-- Analyze sales distribution based on supplier country.
-- This represents supplier location, not customer destination.

SELECT
    supplier_country,
    SUM(total_sales) AS total_sales,
    SUM(amount) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders
FROM fact_sales
GROUP BY supplier_country
ORDER BY total_sales DESC;


-- 9. SUPPLIER PERFORMANCE
-- Evaluate supplier contribution to sales.

SELECT
    supplier_id,
    supplier_name,
    supplier_country,
    COUNT(DISTINCT product_id) AS total_products,
    SUM(amount) AS total_units_sold,
    SUM(total_sales) AS total_sales
FROM fact_sales
GROUP BY
    supplier_id,
    supplier_name,
    supplier_country
ORDER BY total_sales DESC;


-- 10. AVERAGE ORDER VALUE (AOV)
-- Calculate average sales value per order.

SELECT
    SUM(total_sales) /
    NULLIF(COUNT(DISTINCT order_id), 0) AS average_order_value
FROM fact_sales;


-- =====================================================
-- END OF SALES ANALYSIS
-- =====================================================
