
-- =====================================================
-- PROJECT: RETAIL BUSINESS INTELLIGENCE SYSTEM
-- DOMAIN: SALES & CUSTOMER ANALYTICS
-- DATABASE: MYSQL 8.0
-- =====================================================

-- 1. CREATE CUSTOMER TABLE

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    customer_segment VARCHAR(30),
    registration_date DATE
);

-- 2. CREATE PRODUCT TABLE

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    stock_quantity INT
);

-- 3. CREATE ORDERS TABLE

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 4. CREATE ORDER DETAILS TABLE

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- 5. INSERT CUSTOMER DATA

INSERT INTO customers VALUES
(101,'Arun Kumar','Chennai','Tamil Nadu','Premium','2025-01-10'),
(102,'Priya Sharma','Bangalore','Karnataka','Regular','2025-02-15'),
(103,'Rahul Verma','Hyderabad','Telangana','Premium','2025-03-20'),
(104,'Divya Raj','Chennai','Tamil Nadu','Regular','2025-04-12'),
(105,'Karthik S','Coimbatore','Tamil Nadu','Corporate','2025-05-18'),
(106,'Sneha R','Pondicherry','Puducherry','Regular','2025-06-22'),
(107,'Vijay M','Madurai','Tamil Nadu','Premium','2025-07-09'),
(108,'Meena K','Bangalore','Karnataka','Corporate','2025-08-14');

-- 6. INSERT PRODUCT DATA

INSERT INTO products VALUES
(201,'Laptop','Electronics',55000,25),
(202,'Smartphone','Electronics',22000,40),
(203,'Headphones','Accessories',2500,100),
(204,'Office Chair','Furniture',8500,30),
(205,'Keyboard','Accessories',1500,75),
(206,'Monitor','Electronics',12000,20),
(207,'Desk','Furniture',6500,15);

-- 7. INSERT ORDER DATA

INSERT INTO orders VALUES
(301,101,'2025-09-01','Delivered'),
(302,102,'2025-09-03','Delivered'),
(303,103,'2025-09-05','Delivered'),
(304,104,'2025-09-08','Cancelled'),
(305,105,'2025-09-10','Delivered'),
(306,106,'2025-09-12','Delivered'),
(307,107,'2025-09-15','Pending'),
(308,108,'2025-09-18','Delivered'),
(309,101,'2025-09-20','Delivered'),
(310,103,'2025-09-22','Delivered');

-- 8. INSERT ORDER ITEM DATA

INSERT INTO order_items VALUES
(1,301,201,1,55000),
(2,301,203,2,2500),
(3,302,202,1,22000),
(4,303,206,2,12000),
(5,304,204,1,8500),
(6,305,207,2,6500),
(7,306,203,3,2500),
(8,307,205,2,1500),
(9,308,201,1,55000),
(10,309,202,2,22000),
(11,310,206,1,12000),
(12,310,205,3,1500);

-- =====================================================
-- BUSINESS ANALYSIS QUERIES
-- =====================================================

-- QUERY 1: DISPLAY ALL CUSTOMERS

SELECT * FROM customers;

-- QUERY 2: FILTER PREMIUM CUSTOMERS

SELECT customer_name, city, customer_segment
FROM customers
WHERE customer_segment = 'Premium';

-- QUERY 3: PRODUCTS SORTED BY PRICE

SELECT product_name, category, unit_price
FROM products
ORDER BY unit_price DESC;

-- QUERY 4: TOTAL CUSTOMERS BY CITY

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- QUERY 5: CATEGORY-WISE PRODUCT ANALYSIS

SELECT category,
       COUNT(*) AS total_products,
       AVG(unit_price) AS average_price,
       MAX(unit_price) AS highest_price
FROM products
GROUP BY category;

-- QUERY 6: TOTAL REVENUE BY ORDER

SELECT o.order_id,
       SUM(oi.quantity * oi.unit_price) AS order_revenue
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY o.order_id
ORDER BY order_revenue DESC;

-- QUERY 7: CUSTOMER PURCHASE ANALYSIS

SELECT c.customer_name,
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- QUERY 8: PRODUCT PERFORMANCE ANALYSIS

SELECT p.product_name,
       SUM(oi.quantity) AS units_sold,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- QUERY 9: OVERALL BUSINESS PERFORMANCE

SELECT
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    AVG(oi.quantity * oi.unit_price) AS average_line_value
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';

-- QUERY 10: ORDER STATUS ANALYSIS

SELECT order_status,
       COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- QUERY 11: HIGH VALUE CUSTOMERS

SELECT c.customer_name,
       SUM(oi.quantity * oi.unit_price) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
HAVING SUM(oi.quantity * oi.unit_price) > 20000
ORDER BY total_spending DESC;

-- QUERY 12: LOW STOCK PRODUCTS

SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 30
ORDER BY stock_quantity ASC;

-- =====================================================
-- END OF BUSINESS INTELLIGENCE PROJECT
-- =====================================================
