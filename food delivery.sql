CREATE DATABASE food_delivery_db;
USE food_delivery_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(100),
    cuisine VARCHAR(50),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100),
    price DECIMAL(8,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_time DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    quantity INT,
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

CREATE TABLE delivery_partner (
    partner_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    partner_id INT,
    pickup_time DATETIME,
    delivered_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id)
);

SHOW TABLES;

USE food_delivery_db;

DROP TABLE IF EXISTS deliveries;
DROP TABLE IF EXISTS delivery_partner;

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY,
    order_id INT,
    partner_id INT,
    pickup_time DATETIME,
    delivered_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (partner_id) REFERENCES delivery_partners(partner_id)
);

SHOW TABLES;
DESCRIBE delivery_partners;

USE food_delivery_db;

DROP TABLE IF EXISTS delivery_partner;

SHOW TABLES;

USE food_delivery_db;

USE food_delivery_db;

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai', '2024-01-10'),
(2, 'Priya', 'Chennai', '2024-02-15'),
(3, 'Karthik', 'Coimbatore', '2024-03-05'),
(4, 'Divya', 'Madurai', '2024-03-20'),
(5, 'Suresh', 'Chennai', '2024-04-12'),
(6, 'Meena', 'Trichy', '2024-05-01'),
(7, 'Vijay', 'Coimbatore', '2024-05-18'),
(8, 'Lakshmi', 'Chennai', '2024-06-09'),
(9, 'Ramesh', 'Madurai', '2024-06-25'),
(10, 'Anitha', 'Chennai', '2024-07-14');

INSERT INTO restaurants VALUES
(1, 'Anjappar', 'Chettinad', 'Chennai', 4.3),
(2, 'Dominos', 'Italian', 'Chennai', 4.1),
(3, 'Saravana Bhavan', 'South Indian', 'Chennai', 4.5),
(4, 'KFC', 'Fast Food', 'Coimbatore', 4.0),
(5, 'Biryani Zone', 'Biryani', 'Madurai', 4.2),
(6, 'Burger Hub', 'Fast Food', 'Chennai', 3.9);

INSERT INTO menu_items VALUES
(1, 1, 'Chicken Chettinad', 220),
(2, 1, 'Mutton Biryani', 280),
(3, 1, 'Parotta', 40),
(4, 2, 'Margherita Pizza', 250),
(5, 2, 'Veg Loaded Pizza', 320),
(6, 2, 'Garlic Bread', 120),
(7, 3, 'Masala Dosa', 90),
(8, 3, 'Idli Sambar', 60),
(9, 3, 'Meals', 150),
(10, 4, 'Zinger Burger', 180),
(11, 4, 'Chicken Bucket', 499),
(12, 4, 'French Fries', 100),
(13, 5, 'Chicken Biryani', 200),
(14, 5, 'Egg Biryani', 160),
(15, 5, 'Chicken 65', 150),
(16, 6, 'Cheese Burger', 140),
(17, 6, 'Veg Burger', 110),
(18, 6, 'Coke', 50);

INSERT INTO delivery_partners VALUES
(1, 'Manoj', 'Chennai', 4.6),
(2, 'Saravanan', 'Chennai', 4.2),
(3, 'Prakash', 'Coimbatore', 4.4),
(4, 'Dinesh', 'Madurai', 4.1),
(5, 'Arjun', 'Chennai', 4.7);

INSERT INTO orders VALUES
(1, 1, 1, '2026-10-01 12:30:00', 'Delivered'),
(2, 2, 2, '2026-10-01 19:45:00', 'Delivered'),
(3, 3, 4, '2026-10-02 13:10:00', 'Delivered'),
(4, 4, 5, '2026-10-03 20:15:00', 'Delivered'),
(5, 5, 3, '2026-10-04 08:30:00', 'Delivered'),
(6, 1, 6, '2026-10-05 21:00:00', 'Cancelled'),
(7, 6, 5, '2026-10-06 13:00:00', 'Delivered'),
(8, 8, 1, '2026-10-08 20:30:00', 'Delivered'),
(9, 2, 3, '2026-10-10 09:00:00', 'Delivered'),
(10, 10, 2, '2026-10-12 19:30:00', 'Delivered'),
(11, 7, 4, '2026-10-15 14:00:00', 'Delivered'),
(12, 1, 1, '2026-11-01 12:45:00', 'Delivered'),
(13, 5, 6, '2026-11-03 20:50:00', 'Delivered'),
(14, 9, 5, '2026-11-05 13:20:00', 'Cancelled'),
(15, 8, 3, '2026-11-07 08:45:00', 'Delivered'),
(16, 2, 2, '2026-11-09 20:00:00', 'Delivered'),
(17, 10, 6, '2026-11-12 21:15:00', 'Delivered'),
(18, 3, 4, '2026-11-15 13:40:00', 'Delivered'),
(19, 1, 3, '2026-11-20 12:10:00', 'Delivered'),
(20, 4, 5, '2026-11-22 19:55:00', 'Delivered');

INSERT INTO order_items VALUES
(1, 1, 1), (1, 3, 3),
(2, 4, 1), (2, 6, 1),
(3, 10, 2), (3, 12, 1),
(4, 13, 2),
(5, 7, 2), (5, 8, 1),
(6, 16, 1), (6, 18, 1),
(7, 14, 1), (7, 15, 1),
(8, 2, 1), (8, 3, 2),
(9, 9, 2),
(10, 5, 1), (10, 6, 2),
(11, 11, 1),
(12, 1, 1), (12, 2, 1),
(13, 16, 2), (13, 17, 1), (13, 18, 2),
(14, 13, 1),
(15, 7, 1), (15, 9, 1),
(16, 4, 2),
(17, 17, 2),
(18, 10, 1), (18, 12, 2),
(19, 8, 2), (19, 7, 2),
(20, 13, 1), (20, 15, 2);

INSERT INTO deliveries VALUES
(1, 1, 1, '2026-10-01 12:40:00', '2026-10-01 13:05:00'),
(2, 2, 2, '2026-10-01 19:55:00', '2026-10-01 20:30:00'),
(3, 3, 3, '2026-10-02 13:20:00', '2026-10-02 13:50:00'),
(4, 4, 4, '2026-10-03 20:25:00', '2026-10-03 21:05:00'),
(5, 5, 5, '2026-10-04 08:40:00', '2026-10-04 09:00:00'),
(6, 7, 4, '2026-10-06 13:10:00', '2026-10-06 13:55:00'),
(7, 8, 1, '2026-10-08 20:40:00', '2026-10-08 21:10:00'),
(8, 9, 2, '2026-10-10 09:10:00', '2026-10-10 09:35:00'),
(9, 10, 5, '2026-10-12 19:40:00', '2026-10-12 20:20:00'),
(10, 11, 3, '2026-10-15 14:10:00', '2026-10-15 14:40:00'),
(11, 12, 1, '2026-11-01 12:55:00', '2026-11-01 13:25:00'),
(12, 13, 2, '2026-11-03 21:00:00', '2026-11-03 21:40:00'),
(13, 15, 5, '2026-11-07 08:55:00', '2026-11-07 09:15:00'),
(14, 16, 1, '2026-11-09 20:10:00', '2026-11-09 20:50:00'),
(15, 17, 2, '2026-11-12 21:25:00', '2026-11-12 21:55:00'),
(16, 18, 3, '2026-11-15 13:50:00', '2026-11-15 14:25:00'),
(17, 19, 5, '2026-11-20 12:20:00', '2026-11-20 12:45:00'),
(18, 20, 4, '2026-11-22 20:05:00', '2026-11-22 20:50:00');

SELECT 'customers' AS tbl, COUNT(*) AS total FROM customers
UNION ALL SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL SELECT 'menu_items', COUNT(*) FROM menu_items
UNION ALL SELECT 'delivery_partners', COUNT(*) FROM delivery_partners
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'deliveries', COUNT(*) FROM deliveries;


SELECT r.name AS restaurant,
       SUM(oi.quantity * mi.price) AS revenue
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN menu_items mi ON oi.item_id = mi.item_id
WHERE o.status = 'Delivered'
GROUP BY r.name
ORDER BY revenue DESC;

SELECT mi.item_name,
       SUM(oi.quantity) AS total_qty
FROM order_items oi
JOIN menu_items mi ON oi.item_id = mi.item_id
GROUP BY mi.item_name
ORDER BY total_qty DESC
LIMIT 5;

SELECT HOUR(order_time) AS order_hour,
       COUNT(*) AS total_orders
FROM orders
GROUP BY HOUR(order_time)
ORDER BY total_orders DESC;

SELECT dp.name AS partner,
       ROUND(AVG(TIMESTAMPDIFF(MINUTE, d.pickup_time, d.delivered_time)), 1) AS avg_delivery_min
FROM deliveries d
JOIN delivery_partners dp ON d.partner_id = dp.partner_id
GROUP BY dp.name
ORDER BY avg_delivery_min;

SELECT dp.name AS partner,
       COUNT(*) AS total_deliveries,
       RANK() OVER (ORDER BY COUNT(*) DESC) AS rnk
FROM deliveries d
JOIN delivery_partners dp ON d.partner_id = dp.partner_id
GROUP BY dp.name;

SELECT r.name AS restaurant,
       COUNT(*) AS total_orders,
       SUM(o.status = 'Cancelled') AS cancelled,
       ROUND(100 * SUM(o.status = 'Cancelled') / COUNT(*), 1) AS cancel_pct
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name
ORDER BY cancel_pct DESC;

SELECT DATE_FORMAT(order_time, '%Y-%m') AS month,
       COUNT(*) AS total_orders
FROM orders
GROUP BY DATE_FORMAT(order_time, '%Y-%m')
ORDER BY month;

SELECT CASE WHEN order_count = 1 THEN 'One-time' ELSE 'Repeat' END AS customer_type,
       COUNT(*) AS customers
FROM (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    GROUP BY customer_id
) t
GROUP BY customer_type;