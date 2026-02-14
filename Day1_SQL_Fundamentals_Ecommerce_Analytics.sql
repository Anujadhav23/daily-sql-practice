-- =====================================================
-- Day 1: SQL Fundamentals - E-Commerce Analytics
-- =====================================================

-- =====================================================
-- 1. Database Schema & Setup
-- =====================================================
-- Run the following script in MS SQL Server to create the database environment used for these challenges.

-- Create Database
CREATE DATABASE DataAnalyst_Day1;
GO
USE DataAnalyst_Day1;
GO

-- Create Tables
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    join_date DATE,
    city VARCHAR(50),
    is_premium BIT
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_count INT
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    user_id INT FOREIGN KEY REFERENCES Users(user_id),
    order_date DATE,
    total_amount DECIMAL(10,2),
    status VARCHAR(20)
);

-- Insert Sample Data
INSERT INTO Users VALUES 
    (1, '2023-01-15', 'Mumbai', 1), 
    (2, '2023-05-20', 'Delhi', 0),
    (3, '2023-11-10', 'Mumbai', 1), 
    (4, '2024-01-05', 'Bangalore', 0),
    (5, '2023-03-12', 'Delhi', 1), 
    (6, '2023-12-25', 'Mumbai', 0);

INSERT INTO Products VALUES 
    (101, 'Electronics', 15000, 50), 
    (102, 'Clothing', 500, 200),
    (103, 'Electronics', 800, 30), 
    (104, 'Home Decor', 1200, 10);

INSERT INTO Orders VALUES 
    (501, 1, '2023-12-01', 5500, 'Shipped'), 
    (502, 2, '2023-12-15', 1200, 'Shipped'),
    (503, 3, '2023-12-20', 6000, 'Pending'), 
    (504, 5, '2024-01-10', 450, 'Cancelled'),
    (505, 1, '2023-06-15', 7000, 'Shipped');
-- =====================================================
-- 2. Challenges and Solutions
-- =====================================================

/* 
=====================================
Q1: The Filter
=====================================
Scenario: Find all users who joined in 2023 and reside in major hubs (Mumbai or Delhi).
*/
SELECT * 
FROM Users
WHERE YEAR(join_date) = 2023
AND city IN ('Mumbai', 'Delhi');


/* 
=====================================
Q2: High-Value Orders
=====================================
Scenario: List all 'Shipped' orders with a total amount greater than 5000.
*/
SELECT * 
FROM Orders
WHERE status = 'Shipped'
AND total_amount > 5000;


/* 
=====================================
Q3: Inventory Check
=====================================
Scenario: Identify the top 3 product categories with the lowest total stock.
*/
SELECT TOP 3 
    category, 
    SUM(stock_count) AS Total_Stock
FROM Products
GROUP BY category
ORDER BY Total_Stock ASC;


/* 
=====================================
Q4: Monthly Revenue
=====================================
Scenario: Calculate the total revenue generated in December 2023.
*/
SELECT SUM(total_amount) AS Total_Revenue
FROM Orders
WHERE order_date >= '2023-12-01' 
AND order_date <= '2023-12-31';


/* 
=====================================
Q5: Customer Loyalty
=====================================
Scenario: Find user IDs for customers who have placed more than 5 orders (Testing HAVING clause logic).
*/
SELECT 
    user_id, 
    COUNT(order_id) AS Total_Orders
FROM Orders
GROUP BY user_id
HAVING COUNT(order_id) > 5;


/* 
=====================================
Q6: Segment Analysis
=====================================
Scenario: Compare the average spending of Premium vs. Non-Premium users.
*/
SELECT 
    u.is_premium, 
    AVG(o.total_amount) AS Average_Spent
FROM Users u
INNER JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.is_premium;


/* 
=====================================
Q7: Inactive Users (Ghost Users)
=====================================
Scenario: Identify users who joined in 2023 but have never placed an order.
*/
SELECT 
    u.user_id, 
    u.city
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL 
AND YEAR(u.join_date) = 2023;


/* 
=====================================
Q8: Recent Activity
=====================================
Scenario: Retrieve the 5 most recent orders including the customer's city.
*/
SELECT TOP 5 
    o.order_id, 
    o.order_date, 
    u.city, 
    o.status
FROM Orders o
INNER JOIN Users u ON u.user_id = o.user_id
ORDER BY o.order_date DESC;

-- =====================================================
-- 3. Key Takeaways from Day 1
-- =====================================================

-- Filtering: 
--   Use WHERE for row-level filters and IN for multiple discrete values.

-- Date Handling: 
--   YEAR() and MONTH() are useful for readability, while date ranges are better for performance on large datasets.

-- Aggregations: 
--   SUM(), AVG(), and COUNT() must be used with a GROUP BY clause for non-aggregated columns.

-- Filtering Aggregates: 
--   Use HAVING to filter results after grouping (e.g., finding users with > 5 orders).

-- Joins: 
--   INNER JOIN returns matching records, while LEFT JOIN is essential for finding missing data (NULLs).

-- Sorting: 
--   ORDER BY DESC puts the most recent dates at the top.