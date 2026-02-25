SELECT * FROM pizza_sales

SELECT SUM(total_price) AS Total_Revenue FROM pizza_sales

SELECT SUM(total_price)/COUNT(DISTINCT order_id) AS Average_Order_Value FROM pizza_sales

SELECT SUM(quantity) AS Total_Pizzas_Sold FROM pizza_sales

SELECT pizza_category,SUM(quantity) AS Total_Pizzas_Sold FROM pizza_sales
GROUP BY pizza_category 

SELECT COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales

SELECT CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS AveragePizzasPerOrder FROM pizza_sales

SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2)) AS Average1_Pizzas_Per_Order FROM pizza_sales

-- VALUE FOR CHARTS

-- 1. Daily Trend
SELECT DATENAME(DW, order_date) AS Order_day , COUNT(DISTINCT order_id) AS Total_orders FROM
pizza_sales GROUP BY DATENAME(DW, order_date)

-- 2. Hourly Trend
SELECT DATEPART(HOUR, order_time) AS Order_hour, COUNT(DISTINCT order_id) AS Total_orders FROM
pizza_sales GROUP BY DATEPART(HOUR, order_time) ORDER BY DATEPART(HOUR, order_time)

-- 3. Percentage of Sales by Pizza Category
SELECT pizza_category, SUM(total_price) AS Total_Sales,SUM(total_price) * 100 / (SELECT SUM(total_price) 
FROM pizza_sales WHERE MONTH(order_date) = 1) AS Total_sales_distribution FROM pizza_sales 
WHERE MONTH(order_date) =  1 GROUP BY pizza_category 

SELECT pizza_category, SUM(total_price) AS Total01_Sales,SUM(total_price) * 100 / (SELECT SUM(total_price) 
FROM pizza_sales) AS Total01_sales_distribution FROM pizza_sales  GROUP BY pizza_category 

-- 4. Percentage of Sales by Pizza Size
SELECT pizza_size,CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales ,CAST(SUM(total_price) * 100 
/ (SELECT SUM(total_price) FROM pizza_sales) AS DECIMAL(10,2)) AS Sales_percent FROM pizza_sales 
GROUP BY pizza_size ORDER BY Sales_percent DESC

-- 5. Total Pizzas Sold by Pizza Category
SELECT pizza_category, SUM(quantity) AS Total_Sold_pizzas FROM pizza_sales GROUP BY pizza_category

-- 6. Top 5 Best sellers by Total Pizzas Sold
SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Pizzas_Sold FROM pizza_sales GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold DESC 

-- 7. Bottom 5 worst sellers by Total Pizzas Sold
SELECT TOP 5 pizza_name, SUM(quantity) AS Total_Pizzas_Sold FROM pizza_sales GROUP BY pizza_name
ORDER BY Total_Pizzas_Sold ASC    