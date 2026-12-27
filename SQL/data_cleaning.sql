-- E-Commerce Sales: data checks
USE ecommerce_analytics;

-- Expected: 2000 rows and 2000 unique order IDs
SELECT COUNT(*) AS total_rows, COUNT(DISTINCT Order_ID) AS unique_orders
FROM ecommerce_sales;

-- Expected: 0
SELECT COUNT(*) AS rows_with_problems
FROM ecommerce_sales
WHERE Order_Date IS NULL OR Customer_Name IS NULL
   OR Total_Sales <= 0 OR Profit IS NULL;

-- View with extra columns used in the analysis
CREATE OR REPLACE VIEW sales_view AS
SELECT *,
       Profit / Total_Sales * 100 AS Profit_Margin,
       YEAR(Order_Date) AS Order_Year,
       MONTH(Order_Date) AS Order_Month
FROM ecommerce_sales;
