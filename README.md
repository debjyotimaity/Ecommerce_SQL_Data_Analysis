# 🛒 E-Commerce Data Analysis | SQL Project

## 📌 Project Overview
This project focuses on analyzing e-commerce sales data using MySQL to understand revenue performance, customer purchasing behavior, product performance, and sales trends.

The objective is to solve 10 real-world business questions using SQL and extract meaningful insights to support data-driven business decisions.

## 🛠️ Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## 📂 Database Tables
The project uses five relational tables:

- `customers` – Customer information and locations.
- `orders` – Order dates, totals, and order statuses.
- `order_items` – Product quantities and individual order details.
- `payments` – Payment methods, amounts, and payment statuses.
- `products` – Product names, categories, and prices.

## 🔍 Business Questions & SQL Analysis

### Business Analysis

**Q1. Total Revenue**
- Calculate the total revenue generated from orders.

**Q2. Total Orders**
- Find the total number of orders placed.

**Q3. Top 5 Best-Selling Products**
- Identify the five products with the highest quantities sold.

**Q4. Highest Revenue-Generating Category**
- Find which product category generates the highest revenue.

**Q5. Top 10 Highest-Spending Customers**
- Identify the top 10 customers based on delivered order spending.

**Q6. Monthly Sales Trends**
- Analyze monthly order volumes and revenue.

**Q7. City-Wise Sales Performance**
- Identify which cities generate the highest sales.

**Q8. Most Popular Payment Method**
- Analyze payment methods based on successful transactions.

**Q9. Order Status Analysis**
- Categorize orders into Delivered, Cancelled, Returned, In Transit, and Processing.

**Q10. Products Never Purchased**
- Identify products that have never been included in an order.

## 💡 SQL Concepts Applied

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions: SUM(), COUNT()
- INNER JOIN
- LEFT JOIN
- CASE Statements
- Subqueries
- Date Functions: DATE_FORMAT()
- Data Filtering and Sorting
- ROUND(), LIMIT

## 📊 Key Learning Outcomes

- Analyzed e-commerce revenue and sales performance.
- Identified top-selling products and product categories.
- Evaluated customer spending behavior.
- Explored monthly and city-wise sales trends.
- Analyzed payment preferences and order statuses.
- Identified products with zero purchases.

## 📁 Project Structure

```text
Ecommerce-SQL-Data-Analysis/
│
├── Dataset/
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── payments.csv
│   └── products.csv
│
├── SQL/
│   └── Ecommerce_Analysis.sql
│
└── README.md
```

---

⭐ If you find this project useful, feel free to explore the repository!
