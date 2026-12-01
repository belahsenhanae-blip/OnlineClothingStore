
-- ==========================================
-- STEP 9: PROCEDURES, FUNCTIONS, TRIGGERS
-- AND MANUAL TRANSACTIONS
-- ==========================================

USE OnlineClothingStore;
GO


-- ==========================================
-- 1. STORED PROCEDURE
-- Update the status of an order
-- ==========================================

CREATE OR ALTER PROCEDURE UpdateOrderStatus
    @OrderID INT,
    @NewStatus VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE Orders
    SET OrderStatus = @NewStatus
    WHERE OrderID = @OrderID;

    IF @@ROWCOUNT = 0
        THROW 50001, 'Order not found.', 1;
END;
GO

-- Execute the stored procedure
EXEC UpdateOrderStatus
    @OrderID = 4,
    @NewStatus = 'Processing';
GO

-- Check the updated order
SELECT * FROM Orders
WHERE OrderID = 4;
GO


-- ==========================================
-- 2. SQL FUNCTION
-- Calculate the total price of an order
-- ==========================================

CREATE OR ALTER FUNCTION dbo.CalculateOrderTotal
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    SELECT @Total =
        ISNULL(SUM(Quantity * UnitPrice), 0)
    FROM OrderDetails
    WHERE OrderID = @OrderID;

    RETURN @Total;
END;
GO

-- Execute the function
SELECT
    OrderID,
    dbo.CalculateOrderTotal(OrderID) AS TotalAmount
FROM Orders;
GO


-- ==========================================
-- 3. SQL TRIGGER
-- Automatically update product stock
-- when a new order detail is inserted
-- ==========================================

CREATE OR ALTER TRIGGER trg_UpdateProductStock
ON OrderDetails
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    -- Check whether enough stock is available
    IF EXISTS (
        SELECT 1
        FROM Products P
        INNER JOIN (
            SELECT ProductID, SUM(Quantity) AS TotalQuantity
            FROM inserted
            GROUP BY ProductID
        ) I ON P.ProductID = I.ProductID
        WHERE P.StockQuantity < I.TotalQuantity
    )
    BEGIN
        THROW 50002, 'Not enough product stock available.', 1;
    END;

    -- Reduce stock automatically
    UPDATE P
    SET P.StockQuantity = P.StockQuantity - I.TotalQuantity
    FROM Products P
    INNER JOIN (
        SELECT ProductID, SUM(Quantity) AS TotalQuantity
        FROM inserted
        GROUP BY ProductID
    ) I ON P.ProductID = I.ProductID;
END;
GO


-- Check that the trigger exists
SELECT name
FROM sys.triggers
WHERE name = 'trg_UpdateProductStock';
GO


-- ==========================================
-- 4. MANUAL TRANSACTION
-- Demonstrate COMMIT and ROLLBACK
-- ==========================================

-- Start a transaction
BEGIN TRANSACTION;

-- Temporarily increase product price
UPDATE Products
SET Price = Price + 10
WHERE ProductID = 1;

-- Display the temporary change
SELECT ProductID, ProductName, Price
FROM Products
WHERE ProductID = 1;

-- Cancel the change
ROLLBACK TRANSACTION;
GO

-- Check the original price
SELECT ProductID, ProductName, Price
FROM Products
WHERE ProductID = 1;
GO


-- ==========================================
-- END OF STEP 9
-- ==========================================
