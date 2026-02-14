# Daily SQL Practice

Daily SQL practice for Data Analytics using MS SQL Server

## Overview

This repository contains daily SQL challenges and solutions to build proficiency in SQL queries, data manipulation, and analysis techniques.

---

## Day 1: SQL Fundamentals - E-Commerce Analytics

### Database Schema

The first day covers fundamental SQL concepts using an E-Commerce database with three main tables:

**Tables:**
- **Users** - Customer information (user_id, join_date, city, is_premium)
- **Products** - Product catalog (product_id, category, price, stock_count)
- **Orders** - Order transactions (order_id, user_id, order_date, total_amount, status)

### Challenges Covered

| Challenge | Topic | Description |
|-----------|-------|-------------|
| Q1 | Filtering | Find users from 2023 in major hubs (Mumbai/Delhi) |
| Q2 | WHERE Clause | List shipped orders with amount > 5000 |
| Q3 | GROUP BY & Ordering | Top 3 product categories by lowest stock |
| Q4 | Date Filtering | Calculate December 2023 revenue |
| Q5 | HAVING Clause | Find customers with 5+ orders |
| Q6 | INNER JOIN & Aggregation | Compare premium vs non-premium spending |
| Q7 | LEFT JOIN | Identify inactive users (no orders) |
| Q8 | Joins & Sorting | 5 most recent orders with customer city |

### Key Concepts Learned

✅ **Filtering** - WHERE clause and IN operator  
✅ **Date Handling** - YEAR() function and date ranges  
✅ **Aggregations** - SUM(), AVG(), COUNT() with GROUP BY  
✅ **Filtering Aggregates** - HAVING clause for grouped results  
✅ **Joins** - INNER JOIN vs LEFT JOIN for different use cases  
✅ **Sorting** - ORDER BY DESC for chronological data  

### Files

- `Day1_SQL_Fundamentals_Ecommerce_Analytics.sql` - All Day 1 queries with setup script and explanations

---

## How to Use

1. Create the database and tables by running the setup section in the SQL file
2. Execute each query to see the results
3. Review the scenarios and understand the business logic behind each query

---

## Requirements

- MS SQL Server (2016 or later)
- SQL Server Management Studio (SSMS) or any SQL client

---

## Progress

- [x] Day 1: SQL Fundamentals - E-Commerce Analytics

---

*Repository maintained for continuous SQL learning and practice.*
