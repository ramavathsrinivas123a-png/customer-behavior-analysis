-- Project 2: Customer Behavior & Segmentation Analysis
-- SQL analysis using SQLite

-- Query 1: Customer Overview
SELECT
    COUNT(CustomerID) AS Total_Customers,
    ROUND(SUM(Total_Spending), 2) AS Total_Customer_Spending,
    ROUND(AVG(Total_Spending), 2) AS Average_Customer_Spending,
    ROUND(AVG(Total_Orders), 2) AS Average_Orders_Per_Customer
FROM customer_metrics;

-- Query 2: Repeat vs. One-Time Customers
SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-Time Customers'
        ELSE 'Repeat Customers'
    END AS Customer_Category,
    COUNT(CustomerID) AS Customer_Count,
    ROUND(
        COUNT(CustomerID) * 100.0 /
        (SELECT COUNT(*) FROM customer_metrics),
        2
    ) AS Percentage
FROM customer_metrics
GROUP BY Customer_Category
ORDER BY Customer_Count DESC;

-- Query 3: Top 10 Customers by Spending
SELECT
    CustomerID,
    ROUND(Total_Spending, 2) AS Total_Spending,
    Total_Orders,
    Total_Quantity,
    Customer_Type
FROM customer_metrics
ORDER BY Total_Spending DESC
LIMIT 10;

-- Query 4: Revenue by Customer Type
SELECT
    Customer_Type,
    COUNT(CustomerID) AS Customer_Count,
    ROUND(SUM(Total_Spending), 2) AS Total_Revenue,
    ROUND(AVG(Total_Spending), 2) AS Average_Spending
FROM customer_metrics
GROUP BY Customer_Type
ORDER BY Total_Revenue DESC;

-- Query 5: Monthly Revenue Trend
SELECT
    Month,
    ROUND(TotalPrice, 2) AS Monthly_Revenue
FROM monthly_revenue
ORDER BY Month;

-- Query 6: RFM Customer Segment Summary
SELECT
    Customer_Segment,
    COUNT(CustomerID) AS Customer_Count,
    ROUND(AVG(Monetary), 2) AS Average_Monetary_Value,
    ROUND(SUM(Monetary), 2) AS Total_Revenue
FROM rfm_analysis
GROUP BY Customer_Segment
ORDER BY Customer_Count DESC;

-- Query 7: Top 10 Products by Revenue
SELECT
    StockCode,
    Description,
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue,
    SUM(Quantity) AS Total_Quantity_Sold
FROM cleaned_retail_data
GROUP BY StockCode, Description
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Query 8: Top 10 Countries by Revenue
SELECT
    Country,
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM cleaned_retail_data
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Query 9: Customer Order Frequency Distribution
SELECT
    Total_Orders,
    COUNT(CustomerID) AS Customer_Count
FROM customer_metrics
GROUP BY Total_Orders
ORDER BY Total_Orders;
