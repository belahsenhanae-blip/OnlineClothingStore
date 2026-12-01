--step 10

USE OnlineClothingStore;
GO

-- 1. UNIQUE INDEX
-- Prevents duplicate supplier contact emails.
-- NULL values are excluded from this index.

IF NOT EXISTS (
    SELECT 1
    FROM sys.indexes
    WHERE name = 'UX_Suppliers_ContactEmail'
      AND object_id = OBJECT_ID('dbo.Suppliers')
)
BEGIN
    CREATE UNIQUE NONCLUSTERED INDEX UX_Suppliers_ContactEmail
    ON dbo.Suppliers(ContactEmail)
    WHERE ContactEmail IS NOT NULL;
END;
GO

-- 2. NON-UNIQUE INDEXES

-- Helps find products by category.
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Products_CategoryID'
      AND object_id = OBJECT_ID('dbo.Products')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Products_CategoryID
    ON dbo.Products(CategoryID);
END;
GO

-- Helps find products by supplier.
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Products_SupplierID'
      AND object_id = OBJECT_ID('dbo.Products')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Products_SupplierID
    ON dbo.Products(SupplierID);
END;
GO

-- Helps find orders belonging to a customer.
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_Orders_CustomerID'
      AND object_id = OBJECT_ID('dbo.Orders')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_Orders_CustomerID
    ON dbo.Orders(CustomerID);
END;
GO

-- Helps find order details by product.
IF NOT EXISTS (
    SELECT 1 FROM sys.indexes
    WHERE name = 'IX_OrderDetails_ProductID'
      AND object_id = OBJECT_ID('dbo.OrderDetails')
)
BEGIN
    CREATE NONCLUSTERED INDEX IX_OrderDetails_ProductID
    ON dbo.OrderDetails(ProductID);
END;
GO

-- 3. DISPLAY ALL CREATED INDEXES

SELECT
    T.name AS TableName,
    I.name AS IndexName,
    I.type_desc AS IndexType,
    I.is_unique AS IsUnique
FROM sys.indexes I
INNER JOIN sys.tables T
    ON I.object_id = T.object_id
WHERE T.name IN (
    'Suppliers',
    'Products',
    'Orders',
    'OrderDetails'
)
AND I.name IS NOT NULL
ORDER BY T.name, I.name;
GO
