-- 1. Top 5 Customers by Total Revenue (Total Spend)
SELECT CustomerID, SUM(Quantity * UnitPrice) AS TotalSpend
FROM retail_data
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY TotalSpend DESC
LIMIT 5;

-- 2. Top 5 Best-Selling Products by Quantity
SELECT StockCode, Description, SUM(Quantity) AS TotalQuantitySold
FROM retail_data
WHERE Quantity > 0
GROUP BY StockCode, Description
ORDER BY TotalQuantitySold DESC
LIMIT 5;

-- 3. Overall Average Order Value (AOV)
SELECT CAST(SUM(TotalRevenue) AS REAL) / COUNT(DISTINCT InvoiceNo) AS AOV
FROM (
    SELECT InvoiceNo, SUM(Quantity * UnitPrice) AS TotalRevenue
    FROM retail_data
    GROUP BY InvoiceNo
);

-- 4. Total Revenue by Country (Top 5)
SELECT Country, SUM(Quantity * UnitPrice) AS TotalRevenue
FROM retail_data
WHERE Country IS NOT NULL
GROUP BY Country
ORDER BY TotalRevenue DESC
LIMIT 5;

-- 5. Monthly Average Order Value (AOV)
SELECT
    STRFTIME('%Y-%m', "InvoiceDate") AS month_year,
    CAST(SUM(Quantity * UnitPrice) AS REAL) / COUNT(DISTINCT InvoiceNo) AS MonthlyAOV
FROM
    retail_data
GROUP BY
    month_year
ORDER BY
    month_year; 

-- 6. Top 5 Customers by Number of Orders
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS NumberOfOrders
FROM retail_data
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY NumberOfOrders DESC
LIMIT 5;

-- 7. Top 5 Products by Total Revenue
SELECT StockCode, Description, SUM(Quantity * UnitPrice) AS ProductRevenue
FROM retail_data
WHERE Quantity > 0
GROUP BY StockCode, Description
ORDER BY ProductRevenue DESC
LIMIT 5;

-- 8. Average Revenue per Country
SELECT Country, CAST(SUM(Quantity * UnitPrice) AS REAL) / COUNT(DIST
INCT InvoiceNo) AS AvgRevenuePerOrder
FROM retail_data
WHERE Country IS NOT NULL   
GROUP BY Country
ORDER BY AvgRevenuePerOrder DESC;

-- 9. Monthly Customer Acquisition (New Customers per Month)
WITH FirstPurchase AS (
    SELECT CustomerID, MIN(STRFTIME('%Y-%m', "InvoiceDate")) AS FirstPurchaseMonth
    FROM retail_data
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)
SELECT FirstPurchaseMonth, COUNT(CustomerID) AS NewCustomers
FROM FirstPurchase
GROUP BY FirstPurchaseMonth
ORDER BY FirstPurchaseMonth;

-- 10. Monthly Customer Retention Rate
WITH MonthlyCustomers AS (
    SELECT STRFTIME('%Y-%m', "InvoiceDate") AS month_year, CustomerID
    FROM retail_data
    WHERE CustomerID IS NOT NULL
    GROUP BY month_year, CustomerID
), Retention AS (
    SELECT
        curr.month_year AS CurrentMonth,
        COUNT(DISTINCT curr.CustomerID) AS CurrentCustomers,
        COUNT(DISTINCT prev.CustomerID) AS RetainedCustomers
    FROM
        MonthlyCustomers curr
    LEFT JOIN
        MonthlyCustomers prev
    ON
        curr.CustomerID = prev.CustomerID
        AND STRFTIME('%Y-%m', DATE(curr.month_year || '-01', '-1 month')) = prev.month_year
    GROUP BY
        curr.month_year
)
SELECT
    CurrentMonth,
    CAST(RetainedCustomers AS REAL) / CurrentCustomers AS RetentionRate
FROM
    Retention
ORDER BY
    CurrentMonth;