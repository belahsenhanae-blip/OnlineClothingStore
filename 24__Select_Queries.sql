
-- STEP 7: DATA RETRIEVAL AND SELECT QUERIES

USE OnlineClothingStore;
GO

-- 1. Display all products
SELECT *
FROM Products;
GO

-- 2. COUNT: Count total customers
SELECT COUNT(*) AS TotalCustomers
FROM Customers;
GO

-- 3. SUM: Calculate total sales
SELECT SUM(Quantity * UnitPrice) AS TotalSales
FROM OrderDetails;
GO

-- 4. AVG: Calculate average product price
SELECT AVG(Price) AS AverageProductPrice
FROM Products;
GO

-- 5. GROUP BY: Count products in each category
SELECT
    CategoryID,
    COUNT(*) AS NumberOfProducts,
    AVG(Price) AS AveragePrice
FROM Products
GROUP BY CategoryID;
GO

-- 6. ORDER BY ASC: Cheapest to most expensive
SELECT ProductName, Price
FROM Products
ORDER BY Price ASC;
GO

-- 7. ORDER BY DESC: Most expensive to cheapest
SELECT ProductName, Price
FROM Products
ORDER BY Price DESC;
GO

-- 8. PAGINATION: First 5 products
SELECT ProductID, ProductName, Price
FROM Products
ORDER BY ProductID
OFFSET 0 ROWS
FETCH NEXT 5 ROWS ONLY;
GO

-- 9. PAGINATION: Next 5 products
SELECT ProductID, ProductName, Price
FROM Products
ORDER BY ProductID
OFFSET 5 ROWS
FETCH NEXT 5 ROWS ONLY;
GO
