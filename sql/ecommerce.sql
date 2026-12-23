CREATE DATABASE IF NOT EXISTS ShopSphere_Ecommerce_DB;

USE ShopSphere_Ecommerce_DB;

SHOW DATABASES;

SELECT DATABASE();

-- Select database
USE ShopSphere_Ecommerce_DB;

-- 1. Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    mobile_number VARCHAR(15),
    city VARCHAR(50),
    registration_date DATE
);

-- 2. Products Table
CREATE TABLE IF NOT EXISTS Products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    unit_price DECIMAL(10,2),
    stock_quantity INT
);

-- 3. Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    order_id VARCHAR(30) PRIMARY KEY,
    original_order_id VARCHAR(30),
    customer_id VARCHAR(20),
    order_date DATE,
    order_status VARCHAR(30),
    source_system VARCHAR(20),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

-- 4. Order_Items Table
CREATE TABLE IF NOT EXISTS Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(30),
    product_id VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

-- 5. Payments Table
CREATE TABLE IF NOT EXISTS Payments (
    payment_id VARCHAR(30) PRIMARY KEY,
    order_reference VARCHAR(30),
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(10,2),
    payment_status VARCHAR(30),

    FOREIGN KEY (order_reference)
    REFERENCES Orders(original_order_id)
);

-- 6. Deliveries Table
CREATE TABLE IF NOT EXISTS Deliveries (
    delivery_id VARCHAR(30) PRIMARY KEY,
    order_reference VARCHAR(30),
    courier_partner VARCHAR(100),
    dispatch_date DATE,
    delivery_date DATE,
    delivery_status VARCHAR(30),

    FOREIGN KEY (order_reference)
    REFERENCES Orders(original_order_id)
);

USE ShopSphere_Ecommerce_DB;

SELECT original_order_id, COUNT(*) AS total
FROM Orders
GROUP BY original_order_id
HAVING COUNT(*) > 1;


ALTER TABLE Orders
ADD CONSTRAINT uq_original_order_id
UNIQUE (original_order_id);

CREATE TABLE IF NOT EXISTS Deliveries (
    delivery_id VARCHAR(30) PRIMARY KEY,
    order_reference VARCHAR(30),
    courier_partner VARCHAR(100),
    dispatch_date DATE,
    delivery_date DATE,
    delivery_status VARCHAR(30),

    CONSTRAINT fk_deliveries_orders
    FOREIGN KEY (order_reference)
    REFERENCES Orders(original_order_id)
);



SHOW TABLES;

DESCRIBE Deliveries;



USE ShopSphere_Ecommerce_DB;

ALTER TABLE Orders
ADD CONSTRAINT uq_original_order_id
UNIQUE (original_order_id);



USE ShopSphere_Ecommerce_DB;

SHOW INDEX FROM Orders;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ShopSphere_Ecommerce_DB'
AND REFERENCED_TABLE_NAME IS NOT NULL;


SHOW TABLES;


SHOW CREATE TABLE Customers;
SHOW CREATE TABLE Products;
SHOW CREATE TABLE Orders;
SHOW CREATE TABLE Order_Items;
SHOW CREATE TABLE Payments;
SHOW CREATE TABLE Deliveries;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'ShopSphere_Ecommerce_DB'
AND REFERENCED_TABLE_NAME IS NOT NULL;



USE ShopSphere_Ecommerce_DB;

CREATE TABLE IF NOT EXISTS Stg_Unified_Orders (
    order_id VARCHAR(30),
    original_order_id VARCHAR(30),
    customer_id VARCHAR(20),
    common_product_id VARCHAR(20),
    standard_order_date DATE,
    quantity INT,
    unit_price DECIMAL(10,2),
    order_status VARCHAR(30),
    source_system VARCHAR(20)
);

SELECT COUNT(*) AS total_records
FROM Stg_Unified_Orders;

SELECT source_system, COUNT(*) AS total_orders
FROM Stg_Unified_Orders
GROUP BY source_system;


INSERT INTO Orders (
    order_id,
    original_order_id,
    customer_id,
    order_date,
    order_status,
    source_system
)
SELECT
    order_id,
    original_order_id,
    customer_id,
    standard_order_date,
    order_status,
    source_system
FROM Stg_Unified_Orders;


INSERT INTO Order_Items (
    order_id,
    product_id,
    quantity,
    unit_price
)
SELECT
    order_id,
    common_product_id,
    quantity,
    unit_price
FROM Stg_Unified_Orders;













SELECT
    source_system,
    COUNT(*) AS total_orders
FROM Orders
GROUP BY source_system;

SELECT COUNT(*) AS total_order_items
FROM Order_Items;

SELECT *
FROM Orders
LIMIT 10;


USE ShopSphere_Ecommerce_DB;

CREATE TABLE IF NOT EXISTS Stg_Unified_Orders (
    order_id VARCHAR(30),
    original_order_id VARCHAR(30),
    customer_id VARCHAR(20),
    common_product_id VARCHAR(20),
    standard_order_date DATE,
    quantity INT,
    unit_price DECIMAL(10,2),
    order_status VARCHAR(30),
    source_system VARCHAR(20)
);


SELECT COUNT(*) AS total_records
FROM Stg_Unified_Orders;

SELECT source_system, COUNT(*) AS total_orders
FROM Stg_Unified_Orders
GROUP BY source_system;





USE ShopSphere_Ecommerce_DB;

CREATE INDEX idx_customers_city
ON Customers(city);

CREATE INDEX idx_products_category
ON Products(category);

CREATE INDEX idx_orders_date
ON Orders(order_date);

CREATE INDEX idx_orders_source
ON Orders(source_system);

CREATE INDEX idx_orders_status
ON Orders(order_status);

CREATE INDEX idx_payments_status
ON Payments(payment_status);

CREATE INDEX idx_payments_date
ON Payments(payment_date);

CREATE INDEX idx_deliveries_status
ON Deliveries(delivery_status);

CREATE INDEX idx_deliveries_dispatch_date
ON Deliveries(dispatch_date);


SHOW INDEX FROM Customers;
SHOW INDEX FROM Products;
SHOW INDEX FROM Orders;
SHOW INDEX FROM Payments;
SHOW INDEX FROM Deliveries;



USE ShopSphere_Ecommerce_DB;

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Deliveries', COUNT(*) FROM Deliveries;



SELECT
    source_system,
    COUNT(*) AS Total_Orders
FROM Orders
GROUP BY source_system;



SELECT COUNT(*) AS Invalid_Customer_References
FROM Orders o
LEFT JOIN Customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;



SELECT COUNT(*) AS Invalid_Product_References
FROM Order_Items oi
LEFT JOIN Products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS Invalid_Product_References
FROM Order_Items oi
LEFT JOIN Products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;



SELECT COUNT(*) AS Invalid_Order_References
FROM Order_Items oi
LEFT JOIN Orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;



SELECT COUNT(*) AS Invalid_Payment_References
FROM Payments p
LEFT JOIN Orders o
ON p.order_reference = o.original_order_id
WHERE o.original_order_id IS NULL;



SELECT COUNT(*) AS Invalid_Delivery_References
FROM Deliveries d
LEFT JOIN Orders o
ON d.order_reference = o.original_order_id
WHERE o.original_order_id IS NULL;


SELECT customer_id, COUNT(*)
FROM Customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*)
FROM Products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM Orders
GROUP BY order_id
HAVING COUNT(*) > 1;



SELECT
    (SELECT COUNT(*) FROM Customers) AS Customers,
    (SELECT COUNT(*) FROM Products) AS Products,
    (SELECT COUNT(*) FROM Orders) AS Orders,
    (SELECT COUNT(*) FROM Order_Items) AS Order_Items,
    (SELECT COUNT(*) FROM Payments) AS Payments,
    (SELECT COUNT(*) FROM Deliveries) AS Deliveries;



USE ShopSphere_Ecommerce_DB;

SHOW TABLES;

SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Deliveries', COUNT(*) FROM Deliveries;


USE ShopSphere_Ecommerce_DB;

SHOW TABLES;


SELECT 'Customers' AS Table_Name, COUNT(*) AS Total_Records FROM Customers
UNION ALL
SELECT 'Products', COUNT(*) FROM Products
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Order_Items', COUNT(*) FROM Order_Items
UNION ALL
SELECT 'Payments', COUNT(*) FROM Payments
UNION ALL
SELECT 'Deliveries', COUNT(*) FROM Deliveries;



























