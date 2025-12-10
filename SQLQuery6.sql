use Sales;


--Trigger – Auto-update Inventory on Sale

--A trigger automatically runs when an event happens. Here, we want to update inventory whenever a new sale is inserted.

CREATE TRIGGER trg_UpdateInventory
ON SaleLines
AFTER INSERT
AS
BEGIN
    -- Update Inventory based on SaleLines inserted
    UPDATE i
    SET i.Quantity = i.Quantity - s.Quantity,
        i.LastUpdated = GETDATE()
    FROM Inventory i
    JOIN inserted s ON i.ProductID = s.ProductID;
END;



--View – Easier Reporting

--A view is like a virtual table that combines data from multiple tables. Example: Sales Report with customer name and product info.

CREATE VIEW vw_SalesReport AS
SELECT 
    s.SaleID,
    c.CustomerName,
    p.ProductName,
    sl.Quantity,
    sl.LineTotal,
    s.SaleDate
FROM SaleLines sl
JOIN Sales s ON sl.SaleID = s.SaleID
JOIN Customers c ON s.CustomerID = c.CustomerID
JOIN Products p ON sl.ProductID = p.ProductID;



--To see the report:

SELECT * FROM vw_SalesReport;


CREATE TABLE Users(
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(100) UNIQUE,
    PasswordHash VARCHAR(200), -- store hashed password, not plain text
    Role VARCHAR(50),          -- Admin, Staff, etc.
    CreatedAt DATETIME DEFAULT GETDATE()
);


--Example: If you often search sales by customer:

CREATE INDEX idx_Sales_CustomerID ON Sales(CustomerID);


--Example: If you search products by SKU:

CREATE UNIQUE INDEX idx_Products_SKU ON Products(SKU);