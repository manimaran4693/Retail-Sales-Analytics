USE retail_sales_db;

SELECT * FROM retail_sales LIMIT 10;

USE retail_sales_db;

SELECT COUNT(*) AS Total_Records
FROM retail_sales;

SELECT 
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales;

SELECT 
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales;

SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Category
ORDER BY Total_Sales DESC;   

SELECT 
    Region,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Region
ORDER BY Total_Sales DESC;           SELECT 
    Product_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;         SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Sales
FROM retail_sales
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Month;      

SELECT
    Customer_Name,
    ROUND(SUM(Sales), 2) AS Total_Sales
FROM retail_sales
GROUP BY Customer_Name
ORDER BY Total_Sales DESC
LIMIT 10;

SELECT
    Region,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Region
ORDER BY Total_Profit DESC;


SELECT
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM retail_sales
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;


SELECT
    Category,
    ROUND(AVG(Discount) * 100, 2) AS Average_Discount_Percentage
FROM retail_sales
GROUP BY Category
ORDER BY Average_Discount_Percentage DESC;