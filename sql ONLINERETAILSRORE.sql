-- EXPLORATORY DATA ANALYSIS 
-- Summary Statistis for Quantity and UnitPrice

SELECT 
    'Quantity' AS Metric,
    AVG(CAST(Quantity AS FLOAT)) AS Mean,
    MIN(Quantity) AS Minimum,
    MAX(Quantity) AS Maximum,
    STDEV(Quantity) AS Standard_Deviation
FROM OnlineRetail_Cleaned

UNION ALL

SELECT 
    'UnitPrice' AS Metric,
    AVG(CAST(UnitPrice AS FLOAT)) AS Mean,
    MIN(UnitPrice) AS Minimum,
    MAX(UnitPrice) AS Maximum,
    STDEV(UnitPrice) AS Standard_Deviation
FROM OnlineRetail_Cleaned;

SELECT DISTINCT TOP 1
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY Quantity) OVER() AS Median_Quantity
FROM OnlineRetail_Cleaned;

SELECT DISTINCT TOP 1
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY UnitPrice) OVER() AS Median_UnitPrice
FROM OnlineRetail_Cleaned;


-- TASK 3: FULL SUMMARY STATISTICS & EDA INSIGHTS

-- SECTION 1: Summary Statistics (Mean, Min, Max, Standard Deviation)
SELECT 
    'Quantity' AS Metric,
    AVG(CAST(Quantity AS FLOAT)) AS Mean,
    MIN(Quantity) AS Minimum,
    MAX(Quantity) AS Maximum,
    STDEV(Quantity) AS Standard_Deviation    
FROM OnlineRetail_Cleaned

UNION ALL

SELECT 
    'UnitPrice' AS Metric,
    AVG(CAST(UnitPrice AS FLOAT)) AS Mean,
    MIN(UnitPrice) AS Minimum,
    MAX(UnitPrice) AS Maximum,
    STDEV(UnitPrice) AS Standard_Deviation
FROM OnlineRetail_Cleaned;


-- SECTION 2: THE 5 INSIGHT PATTERNS

-- 1. Top 10 Selling Products (By Volume)
SELECT TOP 10 StockCode, Description, SUM(Quantity) AS Total_Quantity_Sold
FROM OnlineRetail_Cleaned
WHERE Quantity > 0
GROUP BY StockCode, Description
ORDER BY Total_Quantity_Sold DESC;

-- 2. Top 10 Highest Revenue-Generating Countries
SELECT TOP 10 Country, SUM(Quantity * UnitPrice) AS Total_Revenue
FROM OnlineRetail_Cleaned
GROUP BY Country
ORDER BY Total_Revenue DESC;

-- 3. Monthly Sales Trends (Revenue over time)
SELECT YEAR(InvoiceDate) AS Sales_Year, MONTH(InvoiceDate) AS Sales_Month,
       SUM(Quantity * UnitPrice) AS Monthly_Revenue, COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM OnlineRetail_Cleaned
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY Sales_Year, Sales_Month;

-- 4. Top 10 Most Frequently Purchased Products (By Order Count)
SELECT TOP 10 StockCode, Description, COUNT(DISTINCT InvoiceNo) AS Number_Of_Orders
FROM OnlineRetail_Cleaned
GROUP BY StockCode, Description
ORDER BY Number_Of_Orders DESC;

-- 5. Top 10 High-Value Customers (Purchasing Behavior)
SELECT TOP 10 CustomerID, COUNT(DISTINCT InvoiceNo) AS Total_Orders,
       SUM(Quantity * UnitPrice) AS Total_Spend, AVG(Quantity * UnitPrice) AS Average_Order_Value
FROM OnlineRetail_Cleaned
WHERE CustomerID <> 99999
GROUP BY CustomerID
ORDER BY Total_Spend DESC;
