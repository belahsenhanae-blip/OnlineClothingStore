
USE OnlineClothingStore;
GO

UPDATE Customers
SET Phone = '+37065555555'
WHERE CustomerID = 1;
GO

-- Check the result
SELECT * FROM Customers
WHERE CustomerID = 1;
