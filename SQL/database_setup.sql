-- E-Commerce Sales: database setup
CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;

DROP TABLE IF EXISTS ecommerce_sales;
CREATE TABLE ecommerce_sales (
    Order_ID VARCHAR(20), Order_Date DATE, Customer_Name VARCHAR(100),
    Customer_Segment VARCHAR(30), Country VARCHAR(60), Region VARCHAR(40),
    Product_Category VARCHAR(40), Product_Name VARCHAR(100), Quantity INT,
    Unit_Price DECIMAL(10,2), Discount_Percent INT, Total_Sales DECIMAL(10,2),
    Shipping_Cost DECIMAL(10,2), Profit DECIMAL(10,2), Payment_Method VARCHAR(30)
);

-- Next: import the CSV from the Datasets folder into ecommerce_sales
-- (Table Data Import Wizard, "Use existing table"). Then run data_cleaning.sql.
