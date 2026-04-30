--PIZZA SALES--

select * from pizza_sales

--TOTAL REVENUE
select SUM(total_price) AS Total_Revenue from pizza_sales;

--AVG ORDER VALUE
Select sum(total_price) / count(DISTINCT order_id) AS  Avg_order_value from pizza_sales;

--TOTAL PIZZA SOLD
select sum(quantity) AS Total_pizza_sold from pizza_sales;

--TOTAL ORDERS
select count(DISTINCT order_id) AS Total_order from pizza_sales;

--AVG PIZZA PER ORDER
select sum(quantity) / COUNT(DISTINCT order_id) AS avg_pizza_per_order from pizza_sales;

--AVG PIZZA PER ORDER WITH DECIMAL POINT
select CAST(CAST(sum(quantity) AS DECIMAL(10,2))/ CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2))AS DECIMAL(10,2)) 
AS avg_pizza_per_order from pizza_sales;

--DAILY TREND
SELECT DATENAME (DW, order_date) AS Order_day, COUNT(DISTINCT order_id) AS Total_orders FROM pizza_sales
GROUP BY DATENAME (DW, order_date)

--HOURLY TREND
SELECT DATENAME (HOUR, order_time) AS Order_hours,COUNT(DISTINCT order_id) AS Total_orders FROM pizza_sales
GROUP BY DATENAME (HOUR, order_time)
ORDER BY DATENAME (HOUR, order_time)

--PERCENTAGE OF SALES BY PIZZA CATEGORY
SELECT pizza_category, sum(total_price) AS Total_sales, sum(total_price) * 100 / (select sum(total_price) 
from pizza_sales WHERE MONTH(order_date) = 1) AS PCT FROM pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_category

--PERCENTAGE OF SALES BY PIZZA SALES 
SELECT pizza_size, CAST (sum(total_price) AS DECIMAL (10,2))AS Total_sales, CAST (sum(total_price) * 100 / 
(select sum(total_price) 
from pizza_sales WHERE DATEPART (QUARTER, order_date) = 1) AS DECIMAL(10,2)) AS PCT FROM pizza_sales
WHERE DATEPART (QUARTER, order_date) = 1
GROUP BY pizza_size
ORDER BY PCT DESC

--TOTAL PIZZA SOLD BY THE PIZZA CATEGORY
SELECT pizza_category, SUM(quantity) AS Total_pizza_sold from pizza_sales
GROUP BY pizza_category

-- TOP 5 BEST SELLERS BY TOTAL PIZZA SOLD
SELECT TOP 5 pizza_name, sum(quantity) as total_pizza_sold from pizza_sales
GROUP BY pizza_name
ORDER BY sum(quantity) DESC

-- Bottom 5 WORST SELLERS BY TOTAL PIZZA SOLD
SELECT TOP 5 pizza_name, sum(quantity) as total_pizza_sold from pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_name
ORDER BY sum(quantity) ASC
