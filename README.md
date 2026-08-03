# 🍕 Pizza Sales Data Analysis (SQL Project)

## 📌 Project Overview
This project presents an end-to-end data analysis of a pizza retail chain using **Microsoft SQL Server (SSMS)**. The goal is to analyze operational sales data, understand customer purchasing patterns, and derive actionable business insights such as total revenue, top-selling pizza categories, and peak ordering times.

---

## 🛠️ Tech Stack & Tools
- **Database Management System:** Microsoft SQL Server (SSMS)
- **Language:** SQL
- **Data Source:** Pizza Sales Dataset (4 Relational Tables: `orders`, `order_details`, `pizzas`, `pizza_types`)

---

## 📐 Database Schema & ERD Diagram
The entity-relationship diagram below illustrates the database architecture and key relationships between the tables:

![Database ERD Diagram](images/erd_diagram.png)

---

## 📂 Project Structure
```text
pizza-sales-sql-analysis/
│
├── datasets/                 # Raw CSV data files
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
│
├── queries/                  # SQL scripts (Solutions 1 to 13)
│   ├── solution1.sql
│   ├── solution2.sql
│   └── ...
│
├── images/                   # Screenshots & ERD diagram
│   └── erd_diagram.png
│
├── Questions.txt             # Analysis questions list
└── README.md                 # Project documentation
