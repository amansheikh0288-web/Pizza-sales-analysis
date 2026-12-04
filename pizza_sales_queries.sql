-- Pizza Sales Analysis | MySQL 8+
-- Dataset: cleaned_pizza_sales.csv
-- Columns: pizza_id, order_id, pizza_name_id, quantity, order_date,
-- order_time, unit_price, total_price, pizza_size, pizza_category,
-- pizza_ingredients, pizza_name
--
-- Import the CSV into a table named pizza_sales.
-- If your imported table contains the fully blank "Unnamed: 12" column,
-- it can be omitted from analysis.

-- 1. Inspect the data
SELECT COUNT(*) AS row_count,
       COUNT(DISTINCT order_id) AS total_orders,
       SUM(quantity) AS total_pizzas_sold,
       ROUND(SUM(total_price), 2) AS total_revenue
FROM pizza_sales;

-- 2. Check nulls in key fields
SELECT
  SUM(pizza_id IS NULL) AS null_pizza_id,
  SUM(order_id IS NULL) AS null_order_id,
  SUM(quantity IS NULL) AS null_quantity,
  SUM(order_date IS NULL) AS null_order_date,
  SUM(order_time IS NULL) AS null_order_time,
  SUM(total_price IS NULL) AS null_total_price
FROM pizza_sales;

-- 3. Overall KPIs
SELECT
  ROUND(SUM(total_price), 2) AS total_revenue,
  COUNT(DISTINCT order_id) AS total_orders,
  SUM(quantity) AS total_pizzas_sold,
  ROUND(SUM(total_price) / COUNT(DISTINCT order_id), 2) AS average_order_value,
  ROUND(SUM(quantity) / COUNT(DISTINCT order_id), 2) AS average_pizzas_per_order
FROM pizza_sales;

-- 4. Revenue by month (order_date is stored as DD-MM-YYYY text)
SELECT
  DATE_FORMAT(STR_TO_DATE(order_date, '%d-%m-%Y'), '%Y-%m') AS sales_month,
  ROUND(SUM(total_price), 2) AS revenue,
  COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY sales_month
ORDER BY sales_month;

-- 5. Revenue by day of week
SELECT
  DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS day_name,
  DAYOFWEEK(STR_TO_DATE(order_date, '%d-%m-%Y')) AS day_number,
  ROUND(SUM(total_price), 2) AS revenue,
  COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY day_name, day_number
ORDER BY day_number;

-- 6. Revenue and quantity by pizza category
SELECT
  pizza_category,
  ROUND(SUM(total_price), 2) AS revenue,
  SUM(quantity) AS pizzas_sold,
  COUNT(DISTINCT order_id) AS orders
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue DESC;

-- 7. Revenue and quantity by pizza size
SELECT
  pizza_size,
  ROUND(SUM(total_price), 2) AS revenue,
  SUM(quantity) AS pizzas_sold
FROM pizza_sales
GROUP BY pizza_size
ORDER BY revenue DESC;

-- 8. Top 5 pizzas by quantity sold
SELECT
  pizza_name,
  SUM(quantity) AS pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY pizzas_sold DESC
LIMIT 5;

-- 9. Bottom 5 pizzas by quantity sold
SELECT
  pizza_name,
  SUM(quantity) AS pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY pizzas_sold ASC
LIMIT 5;

-- 10. Top 5 pizzas by revenue
SELECT
  pizza_name,
  ROUND(SUM(total_price), 2) AS revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY revenue DESC
LIMIT 5;

-- 11. Hourly order pattern (order_time is HH:MM:SS)
SELECT
  HOUR(STR_TO_DATE(order_time, '%H:%i:%s')) AS order_hour,
  COUNT(DISTINCT order_id) AS total_orders,
  SUM(quantity) AS pizzas_sold,
  ROUND(SUM(total_price), 2) AS revenue
FROM pizza_sales
GROUP BY order_hour
ORDER BY order_hour;

-- 12. Peak ordering hour
SELECT
  HOUR(STR_TO_DATE(order_time, '%H:%i:%s')) AS order_hour,
  COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY order_hour
ORDER BY total_orders DESC
LIMIT 1;

-- 13. Average order value by month
WITH order_totals AS (
  SELECT
    order_id,
    DATE_FORMAT(STR_TO_DATE(order_date, '%d-%m-%Y'), '%Y-%m') AS sales_month,
    SUM(total_price) AS order_value
  FROM pizza_sales
  GROUP BY order_id, sales_month
)
SELECT
  sales_month,
  ROUND(AVG(order_value), 2) AS average_order_value
FROM order_totals
GROUP BY sales_month
ORDER BY sales_month;

-- 14. Pizza category contribution to total revenue
SELECT
  pizza_category,
  ROUND(SUM(total_price), 2) AS revenue,
  ROUND(100 * SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales), 2) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue DESC;

-- 15. Orders containing more than one pizza
SELECT
  order_id,
  SUM(quantity) AS pizzas_in_order,
  ROUND(SUM(total_price), 2) AS order_value
FROM pizza_sales
GROUP BY order_id
HAVING SUM(quantity) > 1
ORDER BY pizzas_in_order DESC, order_value DESC;

-- 16. Revenue by date
SELECT
  STR_TO_DATE(order_date, '%d-%m-%Y') AS sales_date,
  ROUND(SUM(total_price), 2) AS daily_revenue,
  COUNT(DISTINCT order_id) AS daily_orders
FROM pizza_sales
GROUP BY sales_date
ORDER BY sales_date;

-- 17. Product performance summary
SELECT
  pizza_name,
  pizza_category,
  pizza_size,
  SUM(quantity) AS pizzas_sold,
  ROUND(SUM(total_price), 2) AS revenue,
  ROUND(AVG(unit_price), 2) AS average_unit_price
FROM pizza_sales
GROUP BY pizza_name, pizza_category, pizza_size
ORDER BY revenue DESC;
