CREATE DATABASE ecommerce_business;
USE ecommerce_business;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    gender VARCHAR(10),
    age INT
);
INSERT INTO customers VALUES
(1,'Arun','Chennai','Male',25),
(2,'Priya','Coimbatore','Female',28),
(3,'Karthik','Madurai','Male',32),
(4,'Divya','Salem','Female',24),
(5,'Rahul','Trichy','Male',30),
(6,'Sneha','Erode','Female',27),
(7,'Vignesh','Chennai','Male',35),
(8,'Anitha','Madurai','Female',26),
(9,'Dinesh','Salem','Male',29),
(10,'Meena','Coimbatore','Female',31); 
CREATE TABLE products_detail(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price INT
);
INSERT INTO products_detail VALUES
(101,'Laptop','Electronics',60000),
(102,'Mobile','Electronics',25000),
(103,'Headphones','Electronics',3000),
(104,'Shoes','Fashion',2000),
(105,'T-Shirt','Fashion',800),
(106,'Watch','Accessories',5000),
(107,'Bag','Accessories',1500),
(108,'Keyboard','Electronics',1200),
(109,'Mouse','Electronics',700),
(110,'Jeans','Fashion',1800);
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    payment_mode VARCHAR(50),
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY(product_id) REFERENCES products_detail(product_id)
);
INSERT INTO orders VALUES
(1,1,101,1,'2025-01-01','UPI'),
(2,2,102,2,'2025-01-02','Card'),
(3,3,103,3,'2025-01-03','Cash'),
(4,4,104,1,'2025-01-04','UPI'),
(5,5,105,4,'2025-01-05','Card'),
(6,6,106,2,'2025-01-06','Cash'),
(7,7,107,1,'2025-01-07','UPI'),
(8,8,108,2,'2025-01-08','Card'),
(9,9,109,5,'2025-01-09','Cash'),
(10,10,110,2,'2025-01-10','UPI'),

(11,1,102,1,'2025-01-11','Card'),
(12,2,103,2,'2025-01-12','Cash'),
(13,3,104,3,'2025-01-13','UPI'),
(14,4,105,2,'2025-01-14','Card'),
(15,5,106,1,'2025-01-15','Cash'),
(16,6,107,2,'2025-01-16','UPI'),
(17,7,108,1,'2025-01-17','Card'),
(18,8,109,4,'2025-01-18','Cash'),
(19,9,110,2,'2025-01-19','UPI'),
(20,10,101,1,'2025-01-20','Card'),

(21,1,103,2,'2025-01-21','Cash'),
(22,2,104,1,'2025-01-22','UPI'),
(23,3,105,5,'2025-01-23','Card'),
(24,4,106,2,'2025-01-24','Cash'),
(25,5,107,3,'2025-01-25','UPI'),
(26,6,108,1,'2025-01-26','Card'),
(27,7,109,2,'2025-01-27','Cash'),
(28,8,110,3,'2025-01-28','UPI'),
(29,9,101,1,'2025-01-29','Card'),
(30,10,102,2,'2025-01-30','Cash'),

(31,1,104,1,'2025-02-01','UPI'),
(32,2,105,2,'2025-02-02','Card'),
(33,3,106,1,'2025-02-03','Cash'),
(34,4,107,3,'2025-02-04','UPI'),
(35,5,108,2,'2025-02-05','Card'),
(36,6,109,4,'2025-02-06','Cash'),
(37,7,110,1,'2025-02-07','UPI'),
(38,8,101,1,'2025-02-08','Card'),
(39,9,102,3,'2025-02-09','Cash'),
(40,10,103,2,'2025-02-10','UPI'),

(41,1,105,4,'2025-02-11','Card'),
(42,2,106,1,'2025-02-12','Cash'),
(43,3,107,2,'2025-02-13','UPI'),
(44,4,108,3,'2025-02-14','Card'),
(45,5,109,1,'2025-02-15','Cash'),
(46,6,110,2,'2025-02-16','UPI'),
(47,7,101,1,'2025-02-17','Card'),
(48,8,102,2,'2025-02-18','Cash'),
(49,9,103,3,'2025-02-19','UPI'),
(50,10,104,1,'2025-02-20','Card'),

(51,1,106,1,'2025-02-21','Cash'),
(52,2,107,2,'2025-02-22','UPI'),
(53,3,108,3,'2025-02-23','Card'),
(54,4,109,1,'2025-02-24','Cash'),
(55,5,110,2,'2025-02-25','UPI'),
(56,6,101,1,'2025-02-26','Card'),
(57,7,102,2,'2025-02-27','Cash'),
(58,8,103,1,'2025-02-28','UPI'),
(59,9,104,2,'2025-03-01','Card'),
(60,10,105,3,'2025-03-02','Cash');
SELECT * FROM customers;

SELECT customer_name, city
FROM customers;

-- WHERE CLAUSE -- 

SELECT * FROM customers
WHERE city='Chennai';

-- ORDER BY -- 

SELECT * FROM products_detail
ORDER BY price DESC;

-- AGGREGATE FUNCTIONS -- 

SELECT sum (quantity) AS total_quantity
FROM Customers;
SELECT AVG(price) AS average_price
FROM products_detail;
SELECT MAX (price) AS highest_price
FROM products_detail;
SELECT MIN(price) AS lowest_price
FROM products_detail;

-- GROUP BY -- 

SELECT payment_mode, COUNT(*) AS total_orders
FROM orders
GROUP BY payment_mode;

-- HAVING -- 

SELECT payment_mode,
COUNT(*) AS total_orders
FROM orders
GROUP BY payment_mode
HAVING COUNT(*) > 15;

-- INNER JOIN --

SELECT o.order_id, c.customer_name, p.product_name, p.price, o.quantity
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
INNER JOIN products_detail p
ON o.product_id = p.product_id;

-- LEFT JOIN -- 

SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- CASE STATEMENT -- 

SELECT product_name, price,
CASE
    WHEN price >= 50000 THEN 'Expensive'
    WHEN price >= 5000 THEN 'Medium'
    ELSE 'Low Cost'
END AS product_category
FROM products_detail;

-- SUBQUERY --

SELECT * FROM products_detail
WHERE price >
(
    SELECT AVG(price)
    FROM products_detail
);

-- EXISTS -- 

SELECT customer_name
FROM customers c
WHERE EXISTS
(
    SELECT * FROM orders o
    WHERE c.customer_id = o.customer_id
);

-- ANY -- 

SELECT product_name, price
FROM products_detail
WHERE price > ANY
(
    SELECT price
    FROM products_detail
    WHERE category='Fashion'
);

-- ALL -- 

SELECT product_name, price
FROM products_detail
WHERE price > ALL
(
    SELECT price
    FROM products
    WHERE category='Fashion'
);

-- VIEW -- 

CREATE VIEW sales_report AS
SELECT c.customer_name, p.product_name, o.quantity,
(p.price * o.quantity) AS total_amount
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN products_detail p
ON o.product_id = p.product_id;
SELECT * FROM sales_report;

-- STORED PROCEDURE --

DELIMITER //

CREATE PROCEDURE customer_orders()
BEGIN
    SELECT 
    c.customer_name,
    COUNT(o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_name;
END //

DELIMITER ;

CALL customer_orders();

-- CTE -- 

WITH customer_total AS
(
    SELECT customer_id,
    SUM(quantity) AS total_quantity
    FROM orders
    GROUP BY customer_id
)
SELECT * FROM customer_total;

-- WINDOW FUNCTION -- 

SELECT product_name, category, price,
RANK() OVER(
PARTITION BY category
ORDER BY price DESC
) AS ranking
FROM products_detail;

-- ROW_NUMBER -- 

SELECT product_name,price,
ROW_NUMBER() OVER(ORDER BY price DESC) AS row_num
FROM products_detail;

-- DENSE_RANK -- 

SELECT product_name, price,
DENSE_RANK() OVER(ORDER BY price DESC) AS dense_rank_num
FROM products_detail;

-- NTILE -- 

SELECT product_name, price,
NTILE(4) OVER(ORDER BY price DESC) AS quartile
FROM products_detail;

-- LEAD -- 

SELECT product_name, price,
LEAD(price) OVER(ORDER BY price DESC) AS next_price
FROM products_detail;

-- LAG --

SELECT product_name,price,
LAG(price) OVER(ORDER BY price DESC) AS previous_price
FROM products_detail;

-- INDEX -- 

CREATE INDEX idx_customer
ON orders(customer_id);

-- REAL TIME ANALYTICS QUERIES -- 

-- Top Selling Products --

SELECT p.product_name, SUM(o.quantity) AS total_sold
FROM orders o
JOIN products_detail p
ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Category Wise Sales --

SELECT p.category,SUM(p.price * o.quantity) AS total_sales
FROM orders o
JOIN products_detail p
ON o.product_id = p.product_id
GROUP BY p.category;

-- Most Preferred Payment Method --

SELECT payment_mode,COUNT(*) AS usage_count
FROM orders
GROUP BY payment_mode
ORDER BY usage_count DESC;

drop database  ecommerce_business;



