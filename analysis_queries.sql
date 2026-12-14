-- Retail Sales Analysis: SQL practice queries
-- Import retail_sales_clean.csv into a table named retail_sales.
-- SQL syntax is broadly compatible with SQLite; date functions may vary by database.

-- 1. Total sales, profit and order count
SELECT
  COUNT(DISTINCT OrderID) AS total_orders,
  ROUND(SUM(Revenue_ZAR), 2) AS total_revenue_zar,
  ROUND(SUM(Profit_ZAR), 2) AS total_profit_zar
FROM retail_sales;

-- 2. Monthly revenue
SELECT substr(OrderDate, 1, 7) AS sales_month,
       ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar
FROM retail_sales
GROUP BY sales_month
ORDER BY sales_month;

-- 3. Revenue and profit by product category
SELECT Category,
       ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar,
       ROUND(SUM(Profit_ZAR), 2) AS profit_zar
FROM retail_sales
GROUP BY Category
ORDER BY revenue_zar DESC;

-- 4. Best-selling products by units
SELECT ProductName, SUM(Quantity) AS units_sold,
       ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar
FROM retail_sales
GROUP BY ProductName
ORDER BY units_sold DESC
LIMIT 10;

-- 5. Regional performance
SELECT Region, ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar,
       ROUND(SUM(Profit_ZAR), 2) AS profit_zar
FROM retail_sales
GROUP BY Region
ORDER BY revenue_zar DESC;

-- 6. Sales channel comparison
SELECT SalesChannel, COUNT(DISTINCT OrderID) AS orders,
       ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar
FROM retail_sales
GROUP BY SalesChannel;

-- 7. Discount impact
SELECT DiscountRate,
       ROUND(AVG(Profit_ZAR), 2) AS average_profit_per_order,
       ROUND(SUM(Revenue_ZAR), 2) AS revenue_zar
FROM retail_sales
GROUP BY DiscountRate
ORDER BY DiscountRate;

-- 8. Find possible data-quality issues
SELECT * FROM retail_sales
WHERE Quantity <= 0 OR Revenue_ZAR IS NULL OR Profit_ZAR IS NULL
   OR Region IS NULL OR trim(Region) = '';
