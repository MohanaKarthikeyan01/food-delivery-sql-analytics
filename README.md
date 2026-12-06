# Food Delivery Management & Analytics using SQL

A SQL project built in **MySQL** that models a food delivery platform (like Swiggy/Zomato) and answers real business questions with analytics queries.

## Project Overview

The database stores customers, restaurants, menu items, orders, delivery partners and deliveries. Eight SQL queries analyse restaurant revenue, popular dishes, peak order hours, delivery partner performance, cancellations and customer behaviour.

## Tools Used

- MySQL
- MySQL Workbench
- SQL

## Database Design

The database `food_delivery_db` has 7 tables.

| Table | Purpose |
|---|---|
| `customers` | Customer details |
| `restaurants` | Restaurant details |
| `menu_items` | Items offered by each restaurant |
| `orders` | One row per order |
| `order_items` | Items and quantity in each order |
| `delivery_partners` | Delivery partner details |
| `deliveries` | Pickup and delivery times |

## Files

| File | Description |
|---|---|
| `schema.sql` | Creates the database and all tables |
| `sample_data.sql` | Inserts sample data |
| `analytics_queries.sql` | 8 analytics queries |

## How to Run

Run the files in this order in MySQL Workbench:

1. `schema.sql`
2. `sample_data.sql`
3. `analytics_queries.sql` (run one query at a time to see each result)

## Analytics Queries

1. Top restaurants by revenue
2. Most ordered dishes (Top 5)
3. Peak order hours
4. Average delivery time per partner
5. Delivery partner ranking (window function)
6. Cancelled order percentage per restaurant
7. Monthly order trend
8. Repeat vs one-time customers

## SQL Concepts Used

- Primary keys and foreign keys
- INNER JOIN across multiple tables
- Aggregate functions: SUM, COUNT, AVG
- GROUP BY, ORDER BY, LIMIT
- CASE expressions and subqueries
- Window function: RANK() OVER
- Date functions: HOUR, TIMESTAMPDIFF, DATE_FORMAT

## Key Insights (from sample data)

- Dominos earns the highest revenue (1430), followed by KFC (1339).
- Parotta and Masala Dosa are the most ordered dishes (5 each).
- Peak order hours are 1 PM (lunch) and 8 PM (dinner).
- Arjun is the fastest delivery partner (about 26 minutes on average).
- Burger Hub has the highest cancellation rate (33.3%).
- 7 of 10 customers are repeat customers.

