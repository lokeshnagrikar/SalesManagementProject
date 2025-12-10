--Create Stored Procedures & Functions

USE Sales;

DROP FUNCTION dbo.fn_GetStock;

CREATE FUNCTION dbo.fn_GetStock(@ProductID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Stock INT;
    SELECT @Stock = Quantity FROM Inventory WHERE ProductID = @ProductID;
    RETURN @Stock;
END;

CREATE PROCEDURE dbo.sp_RecordSale
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    DECLARE @UnitPrice DECIMAL(10,2), @TotalAmount DECIMAL(12,2), @SaleID INT;

    SELECT @UnitPrice = UnitPrice FROM Products WHERE ProductID = @ProductID;
    SET @TotalAmount = @Quantity * @UnitPrice;

    -- Insert into Sales
    INSERT INTO Sales (CustomerID, TotalAmount)
    VALUES (@CustomerID, @TotalAmount);

    SET @SaleID = SCOPE_IDENTITY();

    -- Insert into SaleLines
    INSERT INTO SaleLines (SaleID, ProductID, Quantity, UnitPrice)
    VALUES (@SaleID, @ProductID, @Quantity, @UnitPrice);

    -- Update Inventory
    UPDATE Inventory
    SET Quantity = Quantity - @Quantity, LastUpdated = GETDATE()
    WHERE ProductID = @ProductID;
END;


