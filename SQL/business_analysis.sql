-- E-Commerce Sales: business questions
USE ecommerce_analytics;

-- 1. KPI summary
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT Customer_Name) AS total_customers,
    ROUND(AVG(Total_Sales), 2) AS average_order_value,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view;

-- 2. Monthly revenue and profit
SELECT
    Order_Year, Order_Month,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Order_Year, Order_Month
ORDER BY Order_Year, Order_Month;

-- 3. Top 10 products by revenue
SELECT
    Product_Name,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Product_Name
ORDER BY total_revenue DESC
LIMIT 10;

-- 4. Loss-making products
SELECT
    Product_Name,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Product_Name
HAVING SUM(Profit) < 0
ORDER BY total_profit;

-- 5. Category performance
SELECT
    Product_Category,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Product_Category
ORDER BY total_revenue DESC;

-- 6. Regional performance
SELECT
    Region,
    SUM(Shipping_Cost) AS shipping_cost,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Region
ORDER BY total_revenue DESC;

-- 7. Customer segments
SELECT
    Customer_Segment,
    COUNT(DISTINCT Customer_Name) AS customers,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Customer_Segment
ORDER BY total_revenue DESC;

-- 8. Payment methods
SELECT
    Payment_Method,
    COUNT(*) AS total_orders,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Payment_Method
ORDER BY total_revenue DESC;

-- 9. Discount and profit
SELECT
    Discount_Percent,
    COUNT(*) AS total_orders,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Discount_Percent
ORDER BY Discount_Percent;

-- 10. Top 10 customers by revenue
SELECT
    Customer_Name,
    COUNT(*) AS total_orders,
    SUM(Total_Sales) AS total_revenue,
    SUM(Profit) AS total_profit,
    ROUND(SUM(Profit) * 100.0 / SUM(Total_Sales), 2) AS profit_margin
FROM sales_view
GROUP BY Customer_Name
ORDER BY total_revenue DESC
LIMIT 10;

-- 11. Customer value groups
SELECT value_group, COUNT(*) AS customers, SUM(revenue) AS total_revenue
FROM (
    SELECT Customer_Name, SUM(Total_Sales) AS revenue,
           CASE WHEN SUM(Total_Sales) >= 1000 THEN 'High Value'
                WHEN SUM(Total_Sales) >= 300 THEN 'Medium Value'
                ELSE 'Low Value' END AS value_group
    FROM sales_view
    GROUP BY Customer_Name
) AS customer_totals
GROUP BY value_group
ORDER BY total_revenue DESC;
