-- Lesson 3: Power BI from SQL Server, your first report
-- Run SampleShop.sql from Lesson 2 first.
-- This creates one view that joins the 3 tables, ready for Power BI.

USE SampleShop;
GO

CREATE OR ALTER VIEW dbo.SalesDetails
AS
SELECT
    o.OrderID,
    o.OrderDate,
    CONVERT(CHAR(7), o.OrderDate, 120) AS OrderMonth,   -- for example 2026-07
    c.CustomerName,
    c.City,
    p.ProductName,
    p.Category,
    o.Quantity,
    p.UnitPrice,
    o.Quantity * p.UnitPrice AS Sales
FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
JOIN Products  p ON p.ProductID  = o.ProductID;
GO

-- Check it: you should see 200 rows and total sales of 82283.35
SELECT COUNT(*) AS NumberOfRows, SUM(Sales) AS TotalSales
FROM dbo.SalesDetails;

SELECT TOP 10 * FROM dbo.SalesDetails ORDER BY OrderID;
