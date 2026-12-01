
-- Create a practice table
CREATE TABLE TestDelete (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(50)
);
GO

-- Insert sample data
INSERT INTO TestDelete (Name)
VALUES ('Ali'), ('Sara'), ('Adam');
GO

-- Check the data
SELECT * FROM TestDelete;

-- Remove all records
TRUNCATE TABLE TestDelete;
GO

-- Check that the table is empty
SELECT * FROM TestDelete;
GO

-- Remove the practice table
DROP TABLE TestDelete;
GO
