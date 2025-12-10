--Queries & Reports

--Total Sales per Customer
SELECT c.CustomerName, SUM(s.TotalAmount) AS TotalSales
FROM Sales s
JOIN Customers c ON s.CustomerID = c.CustomerID
GROUP BY c.CustomerName;


--Products Low in Stock
SELECT p.ProductName, i.Quantity
FROM Inventory i
JOIN Products p ON i.ProductID = p.ProductID
WHERE i.Quantity < 10;

--Sales Details
SELECT s.SaleID, c.CustomerName, p.ProductName, sl.Quantity, sl.LineTotal
FROM SaleLines sl
JOIN Sales s ON sl.SaleID = s.SaleID
JOIN Customers c ON s.CustomerID = c.CustomerID
JOIN Products p ON sl.ProductID = p.ProductID;