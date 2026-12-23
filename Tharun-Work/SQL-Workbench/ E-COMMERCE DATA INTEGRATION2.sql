
-- ==========================================
-- DAY 03: E-COMMERCE DATA INTEGRATION
-- DATABASE SETUP
-- ==========================================

-- 1. Create database
CREATE DATABASE IF NOT EXISTS ShopSphere_Ecommerce_DB;

-- 2. Select database
USE ShopSphere_Ecommerce_DB;


-- 3. Customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(150),
    mobile_number VARCHAR(20),
    city VARCHAR(100),
    registration_date DATE
);


-- 4. Products table
CREATE TABLE IF NOT EXISTS products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(150),
    category VARCHAR(100),
    brand VARCHAR(100),
    unit_price DECIMAL(12,2),
    stock_quantity INT
);


-- 5. Website orders table
CREATE TABLE IF NOT EXISTS website_orders (
    website_order_id VARCHAR(30) PRIMARY KEY,
    customer_id INT,
    product_id VARCHAR(20),
    order_date DATE,
    quantity INT,
    unit_price DECIMAL(12,2),
    order_status VARCHAR(50)
);


-- 6. Mobile orders table
CREATE TABLE IF NOT EXISTS mobile_orders (
    mobile_order_id VARCHAR(30) PRIMARY KEY,
    customer_mobile VARCHAR(20),
    item_code VARCHAR(20),
    purchase_date VARCHAR(20),
    item_quantity INT,
    selling_price DECIMAL(12,2),
    status VARCHAR(50)
);


-- 7. Payments table
CREATE TABLE IF NOT EXISTS payments (
    payment_id VARCHAR(30) PRIMARY KEY,
    order_reference VARCHAR(30),
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(12,2),
    payment_status VARCHAR(50)
);


-- 8. Product mapping table
CREATE TABLE IF NOT EXISTS product_mapping (
    item_code VARCHAR(20) PRIMARY KEY,
    product_id VARCHAR(20)
);


-- 9. Deliveries table
CREATE TABLE IF NOT EXISTS deliveries (
    delivery_id VARCHAR(30) PRIMARY KEY,
    order_reference VARCHAR(30),
    courier_partner VARCHAR(100),
    dispatch_date DATE,
    delivery_date DATE,
    delivery_status VARCHAR(50)
);


-- 10. Verify all tables
SHOW TABLES;

-- 11. Check database
SELECT DATABASE();

--
USE ShopSphere_Ecommerce_DB;

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total
FROM customers

UNION ALL

SELECT 'Products', COUNT(*) FROM products

UNION ALL

SELECT 'Website Orders', COUNT(*) FROM website_orders

UNION ALL

SELECT 'Mobile Orders', COUNT(*) FROM mobile_orders

UNION ALL

SELECT 'Payments', COUNT(*) FROM payments

UNION ALL

SELECT 'Product Mapping', COUNT(*) FROM product_mapping

UNION ALL

SELECT 'Deliveries', COUNT(*) FROM deliveries;

-- stage 5
SELECT
    (SELECT COUNT(*) FROM website_orders) AS website_orders,
    (SELECT COUNT(*) FROM mobile_orders) AS mobile_orders,
    (SELECT COUNT(*) FROM website_orders) +
    (SELECT COUNT(*) FROM mobile_orders) AS total_orders;

    SELECT
    p.category,
    SUM(w.quantity * w.unit_price) AS total_sales
FROM website_orders w
JOIN products p ON w.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;
SELECT
    p.product_name,
    SUM(w.quantity) AS total_quantity_sold,
    SUM(w.quantity * w.unit_price) AS total_sales
FROM website_orders w
JOIN products p ON w.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(w.quantity * w.unit_price) AS total_purchase_value
FROM website_orders w
JOIN customers c ON w.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_purchase_value DESC
LIMIT 10;

SELECT
    order_date,
    SUM(quantity * unit_price) AS daily_revenue
FROM website_orders
WHERE order_status <> 'Cancelled'
GROUP BY order_date
ORDER BY order_date;

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(quantity * unit_price) AS monthly_revenue
FROM website_orders
WHERE order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

SELECT
    payment_method,
    COUNT(*) AS total_payments,
    SUM(payment_amount) AS total_amount
FROM payments
GROUP BY payment_method
ORDER BY total_payments DESC;

SELECT *
FROM payments
WHERE payment_status = 'Failed';


SELECT *
FROM website_orders
WHERE order_status = 'Cancelled';

SELECT *
FROM deliveries
WHERE delivery_status = 'Pending';



SELECT
    order_status,
    COUNT(*) AS total_orders
FROM website_orders
WHERE order_status IN ('Delivered', 'Returned')
GROUP BY order_status;


SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    SUM(w.quantity * w.unit_price) AS total_sales
FROM customers c
JOIN website_orders w ON c.customer_id = w.customer_id
GROUP BY c.city
ORDER BY total_sales DESC;


SELECT
    p.product_id,
    p.product_name,
    p.stock_quantity,
    SUM(w.quantity) AS total_quantity_sold
FROM products p
JOIN website_orders w ON p.product_id = w.product_id
GROUP BY p.product_id, p.product_name, p.stock_quantity
HAVING p.stock_quantity < 10
   AND SUM(w.quantity) > 5
ORDER BY total_quantity_sold DESC;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(w.website_order_id) AS total_orders
FROM customers c
JOIN website_orders w ON c.customer_id = w.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(w.website_order_id) > 1
ORDER BY total_orders DESC;

SELECT
    w.website_order_id,
    w.quantity,
    w.unit_price,
    (w.quantity * w.unit_price) AS calculated_amount,
    p.payment_amount,
    p.payment_status
FROM website_orders w
JOIN payments p
    ON w.website_order_id = p.order_reference
WHERE ABS((w.quantity * w.unit_price) - p.payment_amount) > 0.01;

-- Stage 06 – Build an Order Reconciliation Engine
SELECT w.website_order_id
FROM website_orders w
LEFT JOIN payments p
    ON w.website_order_id = p.order_reference
WHERE p.payment_id IS NULL;

SELECT p.*
FROM payments p
LEFT JOIN website_orders w
    ON p.order_reference = w.website_order_id
LEFT JOIN mobile_orders m
    ON p.order_reference = m.mobile_order_id
WHERE w.website_order_id IS NULL
  AND m.mobile_order_id IS NULL;

  SELECT p.*
FROM payments p
LEFT JOIN website_orders w
    ON p.order_reference = w.website_order_id
LEFT JOIN mobile_orders m
    ON p.order_reference = m.mobile_order_id
WHERE w.website_order_id IS NULL
  AND m.mobile_order_id IS NULL;

  SELECT
    w.website_order_id,
    w.order_status,
    p.payment_amount,
    p.payment_status
FROM website_orders w
JOIN payments p
    ON w.website_order_id = p.order_reference
WHERE w.order_status = 'Cancelled'
  AND p.payment_status = 'Successful';


SELECT
    w.website_order_id,
    p.payment_status
FROM website_orders w
JOIN payments p
    ON w.website_order_id = p.order_reference
LEFT JOIN deliveries d
    ON w.website_order_id = d.order_reference
WHERE p.payment_status = 'Successful'
  AND d.delivery_id IS NULL;


  SELECT
    w.website_order_id,
    w.order_status,
    d.delivery_status
FROM website_orders w
JOIN deliveries d
    ON w.website_order_id = d.order_reference
WHERE w.order_status = 'Cancelled'
  AND d.delivery_status = 'Delivered';


-- e commerce analysis
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(quantity * unit_price) AS monthly_revenue
FROM website_orders
WHERE order_status <> 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
