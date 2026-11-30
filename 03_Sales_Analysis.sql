USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerName,
    c.City,
    o.OrderID,
    o.OrderDate,
    p.ProductName,
    od.Quantity,
    od.UnitPrice,
    (od.Quantity * od.UnitPrice) AS TotalAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
INNER JOIN Products p
    ON od.ProductID = p.ProductID;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerName,
    c.City,
    SUM(od.Quantity * od.UnitPrice) AS TotalSales,
    COUNT(DISTINCT o.OrderID) AS TotalOrders
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerName,
    c.City
ORDER BY TotalSales DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.City,
    SUM(od.Quantity * od.UnitPrice) AS TotalSales,
    COUNT(DISTINCT o.OrderID) AS TotalOrders
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY c.City
ORDER BY TotalSales DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    p.ProductName,
    p.Category,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Quantity * od.UnitPrice) AS TotalSales
FROM Products p
INNER JOIN OrderDetails od
    ON p.ProductID = od.ProductID
GROUP BY
    p.ProductName,
    p.Category
ORDER BY TotalSales DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    YEAR(o.OrderDate) AS SalesYear,
    MONTH(o.OrderDate) AS SalesMonth,
    SUM(od.Quantity * od.UnitPrice) AS MonthlySales,
    COUNT(DISTINCT o.OrderID) AS TotalOrders
FROM Orders o
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    YEAR(o.OrderDate),
    MONTH(o.OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;
GO

USE RetailSalesAnalytics;
GO

SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    SUM(od.Quantity * od.UnitPrice) AS OrderTotal
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    o.OrderID,
    c.CustomerName,
    o.OrderDate
HAVING SUM(od.Quantity * od.UnitPrice) > 20000
ORDER BY OrderTotal DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    (SELECT SUM(Quantity * UnitPrice)
     FROM OrderDetails) AS TotalRevenue,

    (SELECT COUNT(*) FROM Orders) AS TotalOrders,

    (SELECT COUNT(*) FROM Customers) AS TotalCustomers,

    (SELECT COUNT(DISTINCT ProductID)
     FROM OrderDetails) AS ProductsSold,

    (SELECT AVG(OrderTotal)
     FROM (
         SELECT
             OrderID,
             SUM(Quantity * UnitPrice) AS OrderTotal
         FROM OrderDetails
         GROUP BY OrderID
     ) AS T) AS AverageOrderValue;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    SUM(od.Quantity) AS TotalQuantity,
    SUM(od.Quantity * od.UnitPrice) AS TotalSpent
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerID,
    c.CustomerName,
    c.City
ORDER BY TotalSpent DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City,
    SUM(od.Quantity * od.UnitPrice) AS TotalSpent
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerID,
    c.CustomerName,
    c.City
HAVING SUM(od.Quantity * od.UnitPrice) > 30000
ORDER BY TotalSpent DESC;
GO
USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
GO

USE RetailSalesAnalytics;
GO

SELECT
    o.OrderID,
    c.CustomerName,
    o.OrderDate,
    SUM(od.Quantity * od.UnitPrice) AS OrderTotal
FROM Orders o
INNER JOIN Customers c
    ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    o.OrderID,
    c.CustomerName,
    o.OrderDate
HAVING SUM(od.Quantity * od.UnitPrice) > 50000
ORDER BY OrderTotal DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT MAX(OrderTotal) AS SecondHighestOrder
FROM
(
    SELECT
        OrderID,
        SUM(Quantity * UnitPrice) AS OrderTotal
    FROM OrderDetails
    GROUP BY OrderID
) AS OrderSummary
WHERE OrderTotal <
(
    SELECT MAX(OrderTotal)
    FROM
    (
        SELECT
            OrderID,
            SUM(Quantity * UnitPrice) AS OrderTotal
        FROM OrderDetails
        GROUP BY OrderID
    ) AS OrderSummary2
);
GO

USE RetailSalesAnalytics;
GO

SELECT
    OrderID,
    OrderTotal,
    RANK() OVER (ORDER BY OrderTotal DESC) AS OrderRank
FROM
(
    SELECT
        OrderID,
        SUM(Quantity * UnitPrice) AS OrderTotal
    FROM OrderDetails
    GROUP BY OrderID
) AS OrderSummary;
GO

USE RetailSalesAnalytics;
GO

SELECT
    OrderID,
    OrderDate,
    OrderTotal,
    SUM(OrderTotal) OVER (
        ORDER BY OrderDate
    ) AS RunningTotal
FROM
(
    SELECT
        o.OrderID,
        o.OrderDate,
        SUM(od.Quantity * od.UnitPrice) AS OrderTotal
    FROM Orders o
    INNER JOIN OrderDetails od
        ON o.OrderID = od.OrderID
    GROUP BY
        o.OrderID,
        o.OrderDate
) AS OrderSummary
ORDER BY OrderDate;
GO

USE RetailSalesAnalytics;
GO

WITH MonthlySales AS
(
    SELECT
        YEAR(o.OrderDate) AS SalesYear,
        MONTH(o.OrderDate) AS SalesMonth,
        SUM(od.Quantity * od.UnitPrice) AS TotalSales
    FROM Orders o
    INNER JOIN OrderDetails od
        ON o.OrderID = od.OrderID
    GROUP BY
        YEAR(o.OrderDate),
        MONTH(o.OrderDate)
)
SELECT
    SalesYear,
    SalesMonth,
    TotalSales,
    LAG(TotalSales) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS PreviousMonthSales,
    TotalSales - LAG(TotalSales) OVER (
        ORDER BY SalesYear, SalesMonth
    ) AS SalesDifference,
    CAST(
        (TotalSales - LAG(TotalSales) OVER (
            ORDER BY SalesYear, SalesMonth
        )) * 100.0
        / NULLIF(LAG(TotalSales) OVER (
            ORDER BY SalesYear, SalesMonth
        ), 0)
        AS DECIMAL(10,2)
    ) AS GrowthPercentage
FROM MonthlySales
ORDER BY SalesYear, SalesMonth;
GO
USE RetailSalesAnalytics;
GO

SELECT
    SUM(od.Quantity * od.UnitPrice) AS TotalRevenue,
    COUNT(DISTINCT o.OrderID) AS TotalOrders,
    COUNT(DISTINCT o.CustomerID) AS TotalCustomers,
    SUM(od.Quantity) AS TotalQuantitySold,
    (
        SELECT AVG(OrderTotal)
        FROM
        (
            SELECT
                OrderID,
                SUM(Quantity * UnitPrice) AS OrderTotal
            FROM OrderDetails
            GROUP BY OrderID
        ) AS OrderSummary
    ) AS AverageOrderValue
FROM Orders o
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City,
    SUM(od.Quantity * od.UnitPrice) AS TotalSpent,
    CASE
        WHEN SUM(od.Quantity * od.UnitPrice) >= 50000 THEN 'VIP Customer'
        WHEN SUM(od.Quantity * od.UnitPrice) >= 20000 THEN 'Regular Customer'
        ELSE 'Low Value Customer'
    END AS CustomerSegment
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od
    ON o.OrderID = od.OrderID
GROUP BY
    c.CustomerID,
    c.CustomerName,
    c.City
ORDER BY TotalSpent DESC;
GO

USE RetailSalesAnalytics;
GO

WITH CustomerSales AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        c.City,
        SUM(od.Quantity * od.UnitPrice) AS TotalSpent
    FROM Customers c
    INNER JOIN Orders o
        ON c.CustomerID = o.CustomerID
    INNER JOIN OrderDetails od
        ON o.OrderID = od.OrderID
    GROUP BY
        c.CustomerID,
        c.CustomerName,
        c.City
)
SELECT TOP 3
    CustomerID,
    CustomerName,
    City,
    TotalSpent
FROM CustomerSales
ORDER BY TotalSpent DESC;
GO

USE RetailSalesAnalytics;
GO

SELECT
    c.CustomerID,
    c.CustomerName,
    c.City
FROM Customers c
LEFT JOIN Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
GO

USE RetailSalesAnalytics;
GO

SELECT
    p.ProductID,
    p.ProductName,
    p.Category,
    p.Price
FROM Products p
LEFT JOIN OrderDetails od
    ON p.ProductID = od.ProductID
WHERE od.ProductID IS NULL;
GO

USE RetailSalesAnalytics;
GO

SELECT
    p.Category,
    SUM(od.Quantity) AS TotalQuantitySold,
    SUM(od.Quantity * od.UnitPrice) AS TotalRevenue,
    COUNT(DISTINCT o.OrderID) AS TotalOrders
FROM Products p
INNER JOIN OrderDetails od
    ON p.ProductID = od.ProductID
INNER JOIN Orders o
    ON od.OrderID = o.OrderID
GROUP BY p.Category
ORDER BY TotalRevenue DESC;
GO