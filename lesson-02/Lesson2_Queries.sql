-- Lesson 2: your first 5 queries
-- Run SampleShop.sql first, then run each query one at a time
-- (select it and press F5 in SSMS).

USE SampleShop;
GO

-- 1. SELECT: show the customer list
SELECT CustomerName, City
FROM Customers;

-- 2. WHERE: only the customers in New York
SELECT CustomerName, City
FROM Customers
WHERE City = 'New York';

-- 3. ORDER BY with TOP: the 5 most expensive products
SELECT TOP 5 ProductName, UnitPrice
FROM Products
ORDER BY UnitPrice DESC;

-- 4. GROUP BY: how many orders each customer placed
SELECT CustomerID, COUNT(*) AS NumberOfOrders
FROM Orders
GROUP BY CustomerID
ORDER BY NumberOfOrders DESC, CustomerID;

-- 5. JOIN: the top 5 customers by sales, with their names
SELECT TOP 5 c.CustomerName,
       SUM(o.Quantity * p.UnitPrice) AS TotalSales
FROM Orders o
JOIN Customers c ON c.CustomerID = o.CustomerID
JOIN Products  p ON p.ProductID  = o.ProductID
GROUP BY c.CustomerName
ORDER BY TotalSales DESC;

-- Practice: the top 5 products by sales
-- Try it yourself first, then check the answer below.

SELECT TOP 5 p.ProductName,
       SUM(o.Quantity * p.UnitPrice) AS TotalSales
FROM Orders o
JOIN Products p ON p.ProductID = o.ProductID
GROUP BY p.ProductName
ORDER BY TotalSales DESC, p.ProductName;

-- Answer: Coffee Pods (box of 100) 12958.00, Standing Desk 12958.00 (a tie!),
-- Desk Lamp 7826.00, Office Chair 7719.00, Printer Ink Colour 6972.30
