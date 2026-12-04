# 🍕 Pizza Sales Analysis

An end-to-end sales analysis project using **MySQL, Excel and Power BI** to explore revenue, order behaviour, product performance and peak ordering periods.

## Project overview

This project uses a year of pizza sales records to answer practical business questions:

- How much revenue was generated?
- How many orders and pizzas were sold?
- What is the average order value?
- Which pizzas and categories perform best?
- Which hours have the most orders?
- How do sales vary by day, month and pizza size?

## Dataset

- **Rows:** 48,620
- **Period:** 1 January 2015 – 31 December 2015
- **Fields:** order and pizza identifiers, quantity, date/time, unit price, total price, size, category, ingredients and pizza name.
- The uploaded CSV contains one fully blank extra column (`Unnamed: 12`); it is excluded from the SQL analysis.

## Tools

- **MySQL 8+:** SQL queries, aggregations, date/time analysis and KPI calculations
- **Microsoft Excel:** data review and preparation
- **Power BI:** interactive dashboard and visual reporting

## Key results from the supplied CSV

| KPI | Result |
|---|---:|
| Total revenue | **$817,860.05** |
| Total orders | **21,350** |
| Pizzas sold | **49,574** |
| Average order value | **$38.31** |
| Average pizzas per order | **2.32** |
| Top pizza by quantity | **The Classic Deluxe Pizza (2,453)** |
| Busiest order hour | **12:00 PM (2,520 orders)** |

*These figures were recalculated from the CSV supplied for this project. Revenue is the sum of the dataset's `total_price` field.*

## Repository contents

- `README.md` — project overview, methodology and results
- `pizza_sales_queries.sql` — MySQL analysis queries
- `cleaned_pizza_sales.csv` — cleaned dataset (see upload note below)
- `pizza_sales_powerbi_dashboard.pbix` — Power BI dashboard
- `Screenshot home page .png` — dashboard overview
- `Screenshot Best and Worst sellers.png` — product performance view

## SQL analysis

The query file covers:

1. Dataset row count and data-quality checks
2. Overall KPIs
3. Monthly revenue and day-of-week performance
4. Revenue and quantity by category and size
5. Top and bottom pizzas by quantity
6. Top pizzas by revenue
7. Hourly order trends and peak hour
8. Average order value by month
9. Category revenue contribution
10. Multi-pizza orders and daily revenue

**How to run:** Import the CSV into MySQL as a table named `pizza_sales`, then run the statements in `pizza_sales_queries.sql`. The date strings are parsed with `STR_TO_DATE(..., '%d-%m-%Y')`.

## Dashboard preview

### Overview
![Pizza sales dashboard overview](Screenshot%20home%20page%20.png)

### Best and worst sellers
![Pizza best and worst sellers](Screenshot%20Best%20and%20Worst%20sellers.png)

## What I practised

- Reviewing and preparing a structured sales dataset
- Writing SQL queries with aggregate functions, grouping, sorting, CTEs and date/time functions
- Defining business KPIs
- Comparing product, category and size performance
- Presenting findings through a Power BI dashboard

## Limitations

The dataset contains sales values but no ingredient costs or operating expenses. Therefore, this project reports **revenue and sales performance**, not profit or profitability.

## About

**Aman** — aspiring Data Analyst

Skills practised in this project: SQL, Excel and Power BI.

