USE Sales;


select * from Users;
-- Insert sample users with different roles
INSERT INTO Users (Username, PasswordHash, Role)
VALUES
('admin', 'hashed_admin_password_123', 'Admin'),
('manager', 'hashed_manager_password_456', 'Manager'),
('sales1', 'hashed_sales1_password_789', 'Sales'),
('sales2', 'hashed_sales2_password_abc', 'Sales'),
('staff1', 'hashed_staff1_password_def', 'Staff'),
('john.doe', 'hashed_john_password_ghi', 'Manager'),
('sarah.smith', 'hashed_sarah_password_jkl', 'Admin');



 select * from Customers;

INSERT INTO Customers (CustomerName, Email)
VALUES 
('Alice Johnson', 'alice@example.com'),
('Bob Smith', 'bob@example.com'),
('Charlie Brown', 'charlie@example.com');



 select * from Products;

INSERT INTO Products (SKU, ProductName, Category, UnitPrice)
VALUES
('SKU001', 'Laptop', 'Electronics', 50000),
('SKU002', 'Smartphone', 'Electronics', 20000),
('SKU003', 'Headphones', 'Accessories', 2000),
('SKU004', 'Tablet', 'Electronics', 30000),
('SKU005', 'Keyboard', 'Accessories', 1500);


 select * from Inventory;

INSERT INTO Inventory (ProductID, Quantity) 
VALUES
(7, 10),
(8, 200),
(9, 25),
(10, 15),
(11, 50);


 select * from Sales;

INSERT INTO Sales (CustomerID, TotalAmount)
VALUES 
(6, 52000),
(7, 20000),
(8, 35000);


 select * from SaleLines;

INSERT INTO SaleLines (SaleID, ProductID, Quantity, UnitPrice)
VALUES
(6, 7, 1, 50000),
(6, 9, 1, 2000),
(7, 8, 1, 20000),
(8, 10, 1, 30000),
(8, 11, 2, 1500);