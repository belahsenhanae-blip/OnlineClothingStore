
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,                               (This table stores orders placed by customers.)
    OrderDate DATETIME2 DEFAULT SYSDATETIME(),
    OrderStatus VARCHAR(20) NOT NULL DEFAULT 'Pending',     
    ShippingAddress VARCHAR(255) NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT CK_Orders_Status
        CHECK (OrderStatus IN
        ('Pending', 'Processing', 'Shipped',
         'Delivered', 'Cancelled'))                (  each order belongs to one customer.)
);
