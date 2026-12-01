
-- STEP 8: TABLE JOINS AND VIEWS

USE OnlineClothingStore;
GO

-- 1. INNER JOIN: Join Customers and Orders

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderDate,
    Orders.OrderStatus
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
GO


-- 2. LEFT JOIN: Display all customers and their orders

SELECT
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderStatus
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;
GO


-- 3. INNER JOIN: Join three tables
-- Customers, Orders and OrderDetails

SELECT
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderDate,
    OrderDetails.ProductID,
    OrderDetails.Quantity,
    OrderDetails.UnitPrice
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
INNER JOIN OrderDetails
ON Orders.OrderID = OrderDetails.OrderID;
GO


-- 4. INNER JOIN: Join Products and Categories

SELECT
    Products.ProductName,
    Products.Price,
    Categories.CategoryName
FROM Products
INNER JOIN Categories
ON Products.CategoryID = Categories.CategoryID
ORDER BY Categories.CategoryName;
GO


-- 5. CREATE VIEW: Combine four tables

CREATE OR ALTER VIEW CustomerOrderDetailsView
AS
SELECT
    Customers.FirstName,
    Customers.LastName,
    Orders.OrderID,
    Orders.OrderDate,
    Products.ProductName,
    OrderDetails.Quantity,
    OrderDetails.UnitPrice,
    (OrderDetails.Quantity * OrderDetails.UnitPrice)
        AS TotalPrice
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
INNER JOIN OrderDetails
ON Orders.OrderID = OrderDetails.OrderID
INNER JOIN Products
ON OrderDetails.ProductID = Products.ProductID;
GO


-- 6. DISPLAY THE VIEW

SELECT *
FROM CustomerOrderDetailsView;
GO


-- 7. CHECK IF THE VIEW EXISTS

SELECT *
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_NAME = 'CustomerOrderDetailsView';
GO
