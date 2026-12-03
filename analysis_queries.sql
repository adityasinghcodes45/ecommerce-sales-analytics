-- E-Commerce Sales & Customer Analytics
-- PostgreSQL / MySQL-style SQL

-- 1. Total sales, profit and orders
SELECT COUNT(DISTINCT Order_ID) AS total_orders,
       ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit
FROM ecommerce_sales_data;

-- 2. Monthly sales and profit
SELECT DATE_FORMAT(Order_Date, '%Y-%m') AS month,
       ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit
FROM ecommerce_sales_data
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY month;

-- 3. Top 5 products by sales
SELECT Product, ROUND(SUM(Sales),2) AS total_sales
FROM ecommerce_sales_data
GROUP BY Product
ORDER BY total_sales DESC
LIMIT 5;

-- 4. Region performance
SELECT Region, ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit
FROM ecommerce_sales_data
GROUP BY Region
ORDER BY sales DESC;

-- 5. Category performance
SELECT Category, ROUND(SUM(Sales),2) AS sales,
       ROUND(SUM(Profit),2) AS profit
FROM ecommerce_sales_data
GROUP BY Category
ORDER BY profit DESC;

-- 6. Top customers by revenue
SELECT Customer_ID, ROUND(SUM(Sales),2) AS revenue
FROM ecommerce_sales_data
GROUP BY Customer_ID
ORDER BY revenue DESC
LIMIT 10;

-- 7. Loss-making products
SELECT Product, ROUND(SUM(Profit),2) AS profit
FROM ecommerce_sales_data
GROUP BY Product
HAVING SUM(Profit) < 0
ORDER BY profit;
