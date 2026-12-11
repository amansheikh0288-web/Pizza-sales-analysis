# 🍕 Pizza Sales Analysis

<p align="center">
  <strong>End-to-end data analysis with MySQL, Excel, and Power BI</strong>
</p>

An analytical case study exploring revenue, order behaviour, product performance, customer ordering patterns, and peak sales periods.

## Project Overview

This project analyses one year of pizza sales records to answer practical business questions:

- How much revenue was generated?
- How many orders and pizzas were sold?
- What is the average order value?
- Which pizzas and categories perform best?
- Which hours have the most orders?
- How do sales vary by day, month and pizza size?

## Dataset

- **Rows:** 48,620
- **Period:** 1 January 2015 – 31 December 2015
- **Columns:** 12 meaningful fields
- **File:** `cleaned_pizza_sales.csv`
- The fully blank `Unnamed: 12` column from the original data was removed during cleaning.

The dataset includes order and pizza identifiers, quantity, date/time, unit price, total price, size, category, ingredients and pizza name.

## Tools Used

- **MySQL 8+:** SQL queries, aggregations, date/time analysis and KPI calculations
- **Microsoft Excel:** data review and preparation
- **Power BI:** interactive dashboard and visual reporting

## Key Results

| KPI | Result |
|---|---:|
| Total revenue | **$817,860.05** |
| Total orders | **21,350** |
| Pizzas sold | **49,574** |
| Average order value | **$38.31** |
| Average pizzas per order | **2.32** |
| Top pizza by quantity | **The Classic Deluxe Pizza (2,453)** |
| Busiest order hour | **12:00 PM (2,520 orders)** |

*Results are calculated from the supplied sales dataset. Revenue is the sum of the `total_price` field.*

## Repository Contents

- `README.md` — project overview, methodology and results
- `cleaned_pizza_sales.csv` — cleaned dataset
- `pizza_sales_queries.sql` — MySQL analysis queries
- `pizza_sales_powerbi_dashboard.pbix` — Power BI dashboard
- `Screenshot home page .png` — dashboard overview
- `Screenshot Best and Worst sellers.png` — product performance view

## SQL Analysis

The query file covers:

1. Dataset row count and data-quality checks
2. Overall business KPIs
3. Monthly revenue and day-of-week performance
4. Revenue and quantity by category and size
5. Top and bottom pizzas by quantity
6. Top pizzas by revenue
7. Hourly order trends and peak hour
8. Average order value by month
9. Category revenue contribution
10. Multi-pizza orders and daily revenue

### How to Run

1. Import `cleaned_pizza_sales.csv` into MySQL as a table named `pizza_sales`.
2. Open and run the statements in `pizza_sales_queries.sql`.
3. If importing date values as text, use the date format expected by the queries: `%d-%m-%Y`.

## Dashboard Preview

### Overview
![Pizza sales dashboard overview](Screenshot%20home%20page%20.png)

### Best and Worst Sellers
![Pizza best and worst sellers](Screenshot%20Best%20and%20Worst%20sellers.png)

## What I Practised

- Reviewing and preparing a structured sales dataset
- Writing SQL queries with aggregate functions, grouping, sorting, CTEs and date/time functions
- Defining business KPIs
- Comparing product, category and size performance
- Presenting findings through a Power BI dashboard

## Project Limitation

The dataset contains sales values but no ingredient costs or operating expenses. Therefore, this project reports **revenue and sales performance**, not profit or profitability.

## About

**Aman** — Aspiring Data Analyst

Skills practised: SQL, Excel and Power BI.
