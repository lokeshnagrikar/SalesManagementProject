USE Sales;


-- Create useful nonclustered index for Sales by SaleDate
CREATE NONCLUSTERED INDEX IDX_Sales_SaleDate ON Sales (SaleDate);

-- Composite index for SaleLines (help joins/filters)
CREATE NONCLUSTERED INDEX IDX_SaleLines_Product_Sale ON SaleLines (ProductID, SaleID);

-- Index on Inventory.ProductID
CREATE UNIQUE NONCLUSTERED INDEX IDX_Inventory_Product ON Inventory(ProductID);

