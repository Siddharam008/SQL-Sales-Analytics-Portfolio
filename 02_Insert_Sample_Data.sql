USE RetailSalesAnalytics;
GO

-- INSERT CUSTOMERS
INSERT INTO Customers (CustomerName, City)
VALUES
('Rahul Sharma', 'Pune'),
('Amit Patil', 'Mumbai'),
('Sneha Desai', 'Nagpur'),
('Priya Kulkarni', 'Nashik'),
('Rohan Joshi', 'Pune');
GO

-- INSERT PRODUCTS
INSERT INTO Products (ProductName, Category, Price)
VALUES
('Laptop', 'Electronics', 55000),
('Mobile', 'Electronics', 25000),
('Keyboard', 'Accessories', 1500),
('Mouse', 'Accessories', 800),
('Monitor', 'Electronics', 12000);
GO

-- INSERT ORDERS
INSERT INTO Orders (CustomerID, OrderDate)
VALUES
(1, '2026-01-10'),
(2, '2026-01-15'),
(3, '2026-02-05'),
(4, '2026-02-10'),
(5, '2026-03-01');
GO

-- INSERT ORDER DETAILS
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 1500),
(2, 2, 1, 25000),
(3, 5, 2, 12000),
(4, 4, 3, 800),
(5, 1, 1, 55000);
GO

-- VERIFY DATA
SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
GO

USE RetailSalesAnalytics;
GO

SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderDetails;
GO