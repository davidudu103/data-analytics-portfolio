USE Pizzasalesdb;

SELECT Count(*)
FROM pizza_sales;

SELECT *
FROM pizza_sales
LIMIT 10;

#Compute total revenue
SELECT
CONCAT('$',
FORMAT(SUM(Unit_price * quantity), 2)) 
AS total_revenue
FROM pizza_sales;

#Total Orders place
SELECT 
COUNT(DISTINCT order_id) AS
Total_orders
FROM pizza_sales;

#Highest Priced Pizza
SELECT
pizza_name, unit_price
FROM pizza_sales
ORDER BY unit_price DESC
LIMIT 1;

#The most Pizza sized Ordered
SELECT 
pizza_size,
SUM(quantity) AS Total_pizzas_ordered
FROM pizza_sales
GROUP BY pizza_size 
ORDER BY Total_pizzas_ordered DESC;

#Top 5 ordered Pizza type
SELECT
    pizza_name,
    SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

#Distribution by Hour
SELECT
    HOUR(order_time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY order_hour;

#Category wise Revenue Percentage
SELECT
    pizza_category,
    ROUND(SUM(total_price), 2) AS category_revenue,
    CONCAT(
        ROUND(
            SUM(total_price) * 100 /
            (SELECT SUM(total_price) FROM pizza_sales),
            2
        ), '%'
    ) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue_percentage DESC;

#Cumulative Revenue over Time
SELECT
    order_date,
    ROUND(SUM(total_price), 2) AS daily_revenue,
    ROUND(
        SUM(SUM(total_price)) OVER (
            ORDER BY order_date
        ), 2
    ) AS cumulative_revenue
FROM pizza_sales
GROUP BY order_date
ORDER BY order_date;

#Ranking with Windows Function
SELECT
    pizza_name,
    ROUND(SUM(total_price), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(total_price) DESC
    ) AS revenue_rank
FROM pizza_sales
GROUP BY pizza_name;