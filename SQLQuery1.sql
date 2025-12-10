-- Create DB
CREATE DATABASE Sales;

USE Sales;

-- Customers
CREATE TABLE Customers(
  CustomerID INT IDENTITY(1,1) PRIMARY KEY,
  CustomerName VARCHAR(200) NOT NULL,
  Email VARCHAR(200),
  CreatedAt DATETIME DEFAULT GETDATE()
);

-- Products
CREATE TABLE Products(
  ProductID INT IDENTITY(1,1) PRIMARY KEY,
  SKU VARCHAR(50) UNIQUE,
  ProductName VARCHAR(200),
  Category VARCHAR(100),
  UnitPrice DECIMAL(10,2),
  CreatedAt DATETIME DEFAULT GETDATE()
);

-- Inventory
CREATE TABLE Inventory(
  InventoryID INT IDENTITY(1,1) PRIMARY KEY,
  ProductID INT NOT NULL,
  Quantity INT NOT NULL,
  LastUpdated DATETIME DEFAULT GETDATE(),
  CONSTRAINT FK_Inventory_Product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Sales (transactions)
CREATE TABLE Sales(
  SaleID INT IDENTITY(1,1) PRIMARY KEY,
  CustomerID INT NOT NULL,
  SaleDate DATETIME DEFAULT GETDATE(),
  TotalAmount DECIMAL(12,2),
  CONSTRAINT FK_Sales_Customer FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- SalesLines
CREATE TABLE SaleLines(
  SaleLineID INT IDENTITY(1,1) PRIMARY KEY,
  SaleID INT NOT NULL,
  ProductID INT NOT NULL,
  Quantity INT NOT NULL,
  UnitPrice DECIMAL(10,2),
  LineTotal AS (Quantity * UnitPrice) PERSISTED,
  CONSTRAINT FK_SaleLine_Sale FOREIGN KEY (SaleID) REFERENCES Sales(SaleID),
  CONSTRAINT FK_SaleLine_Product FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

