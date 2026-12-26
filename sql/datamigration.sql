CREATE DATABASE `Ecommerce_Migration`;
USE `Ecommerce_Migration`;

CREATE TABLE customers (
  customer_id VARCHAR(32) PRIMARY KEY,
  customer_unique_id VARCHAR(32) NOT NULL,
  customer_zip_code_prefix VARCHAR(10),
  customer_city VARCHAR(100),
  customer_state CHAR(2)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE sellers (
  seller_id VARCHAR(32) PRIMARY KEY,
  seller_zip_code_prefix VARCHAR(10),
  seller_city VARCHAR(100),
  seller_state CHAR(2)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE category_name_translation (
  product_category_name VARCHAR(100) PRIMARY KEY,
  product_category_name_english VARCHAR(100)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE products (
  product_id VARCHAR(32) PRIMARY KEY,
  product_category_name VARCHAR(100),
  product_name_lenght INT NULL,
  product_description_lenght INT NULL,
  product_photos_qty INT NULL,
  product_weight_g INT NULL,
  product_length_cm INT NULL,
  product_height_cm INT NULL,
  product_width_cm INT NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE orders (
  order_id VARCHAR(32) PRIMARY KEY,
  customer_id VARCHAR(32) NOT NULL,
  order_status VARCHAR(30),
  order_purchase_timestamp DATETIME NULL,
  order_approved_at DATETIME NULL,
  order_delivered_carrier_date DATETIME NULL,
  order_delivered_customer_date DATETIME NULL,
  order_estimated_delivery_date DATETIME NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE order_items (
  order_id VARCHAR(32) NOT NULL,
  order_item_id INT NOT NULL,
  product_id VARCHAR(32) NOT NULL,
  seller_id VARCHAR(32) NOT NULL,
  shipping_limit_date DATETIME NULL,
  price DECIMAL(10, 2),
  freight_value DECIMAL(10, 2),
  PRIMARY KEY (order_id, order_item_id)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE order_payments (
  order_id VARCHAR(32) NOT NULL,
  payment_sequential INT NOT NULL,
  payment_type VARCHAR(30),
  payment_installments INT,
  payment_value DECIMAL(10, 2),
  PRIMARY KEY (order_id, payment_sequential)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE order_reviews (
  review_id VARCHAR(32) NOT NULL,
  order_id VARCHAR(32) NOT NULL,
  review_score TINYINT,
  review_comment_title TEXT,
  review_comment_message TEXT,
  review_creation_date DATETIME NULL,
  review_answer_timestamp DATETIME NULL
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE geolocation (
  geolocation_zip_code_prefix VARCHAR(10),
  geolocation_lat DECIMAL(10, 8),
  geolocation_lng DECIMAL(11, 8),
  geolocation_city VARCHAR(100),
  geolocation_state CHAR(2)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;


USE `Ecommerce_Migration`;

SELECT 'customers' AS tbl, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'category_name_translation', COUNT(*) FROM category_name_translation
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation;









USE `Ecommerce_Migration`;

SELECT order_status, COUNT(*) AS cnt
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status;


SELECT COUNT(*) AS orphan_items
FROM order_items oi
LEFT JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;


SELECT COUNT(*) AS orders_without_payment
FROM orders o
LEFT JOIN order_payments op ON o.order_id = op.order_id
WHERE op.order_id IS NULL;


SELECT COUNT(*) AS orders_with_multiple_reviews
FROM (
  SELECT order_id
  FROM order_reviews
  GROUP BY order_id
  HAVING COUNT(*) > 1
) t;


SELECT
  SUM(CASE WHEN p.product_category_name IS NULL OR p.product_category_name = '' THEN 1 ELSE 0 END) AS missing_category,
  SUM(CASE WHEN p.product_category_name IS NOT NULL AND t.product_category_name IS NULL THEN 1 ELSE 0 END) AS missing_translation
FROM products p
LEFT JOIN category_name_translation t
  ON p.product_category_name = t.product_category_name;




USE `Ecommerce_Migration`;


SELECT COUNT(*) AS null_delivery
FROM orders
WHERE order_delivered_customer_date IS NULL;


SELECT MIN(c) AS min_items, ROUND(AVG(c), 2) AS avg_items, MAX(c) AS max_items
FROM (SELECT order_id, COUNT(*) AS c FROM order_items GROUP BY order_id) t;


SELECT MIN(c) AS min_pay, ROUND(AVG(c), 2) AS avg_pay, MAX(c) AS max_pay
FROM (SELECT order_id, COUNT(*) AS c FROM order_payments GROUP BY order_id) t;


SELECT MIN(c) AS min_ord, ROUND(AVG(c), 2) AS avg_ord, MAX(c) AS max_ord
FROM (SELECT customer_unique_id, COUNT(*) AS c FROM customers GROUP BY customer_unique_id) t;